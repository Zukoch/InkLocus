import AppKit
import HortusApple
import SwiftUI

/// A local-first start page. Open routes stay in the shared application/workspace model.
struct ResearchWelcomeView: View {
    @Environment(Workspace.self) private var workspace
    @State private var choosingDestination = false

    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    hero
                    actions
                    recentFolders
                    footer
                }
                .frame(maxWidth: 480, alignment: .leading)
                .padding(32)
                .frame(maxWidth: .infinity, minHeight: geometry.size.height, alignment: .center)
            }
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: "book.closed.fill")
                .font(.system(size: 27, weight: .medium))
                .foregroundStyle(Color.accentColor)
                .frame(width: 56, height: 56)
                .background(Color.accentColor.opacity(0.09), in: RoundedRectangle(cornerRadius: 16))

            Text(verbatim: ProductIdentity.current.name.uppercased())
                .font(.system(size: 13, weight: .semibold))
                .tracking(1.4)
                .foregroundStyle(.secondary)

            Text(L10n.string("Research Workspace"))
                .font(.system(size: 33, weight: .semibold, design: .default))
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)

            Text(L10n.string("A local space for reading, writing, and research."))
                .font(.body)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var actions: some View {
        VStack(alignment: .leading, spacing: 12) {
            Button {
                chooseNewWorkspace()
            } label: {
                Label(L10n.string("New Research Workspace…"), systemImage: "plus.square")
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)

            Text(L10n.string("Start with a research plan, literature review, and experiment log."))
                .font(.callout)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            ViewThatFits(in: .horizontal) {
                HStack(spacing: 10) {
                    openFolderButton
                    openFileButton
                }
                VStack(alignment: .leading, spacing: 8) {
                    openFolderButton
                    openFileButton
                }
            }
        }
        .disabled(workspace.opening || choosingDestination)
    }

    private var openFolderButton: some View {
        Button {
            workspace.chooseFolder()
        } label: {
            Label(L10n.string("Open Folder…"), systemImage: "folder")
        }
        .buttonStyle(.bordered)
        .controlSize(.large)
    }

    private var openFileButton: some View {
        Button {
            workspace.application?.chooseFiles()
        } label: {
            Label(L10n.string("Open File…"), systemImage: "doc.text")
        }
        .buttonStyle(.bordered)
        .controlSize(.large)
        .disabled(workspace.application == nil)
    }

    @ViewBuilder
    private var recentFolders: some View {
        let recent = WelcomeRecentFoldersPolicy.displayed(workspace.recent)
        if !recent.isEmpty {
            VStack(alignment: .leading, spacing: 10) {
                Divider()
                Text(L10n.string("Recent Folders"))
                    .font(.callout.weight(.medium))
                    .foregroundStyle(.secondary)
                ForEach(recent) { item in
                    Button {
                        Task { await workspace.openFolder(item.path) }
                    } label: {
                        HStack(spacing: 11) {
                            Image(systemName: "folder")
                                .font(.system(size: 15))
                                .foregroundStyle(.secondary)
                                .frame(width: 23)
                            VStack(alignment: .leading, spacing: 3) {
                                Text(URL(fileURLWithPath: item.path).lastPathComponent)
                                    .font(.body.weight(.medium))
                                Text(item.path)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(1)
                                    .truncationMode(.middle)
                            }
                            Spacer(minLength: 4)
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundStyle(.tertiary)
                        }
                        .padding(.vertical, 7)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .disabled(workspace.opening || choosingDestination)
                }
            }
        }
    }

    private var footer: some View {
        VStack(alignment: .leading, spacing: 6) {
            Divider()
            Label(L10n.string("No account or cloud required."), systemImage: "lock")
                .font(.caption)
                .foregroundStyle(.secondary)
            Text("Markdown · LaTeX · Mermaid")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
    }

    private func chooseNewWorkspace() {
        let panel = NSSavePanel()
        panel.canCreateDirectories = true
        panel.directoryURL = FileManager.default.homeDirectoryForCurrentUser
        panel.nameFieldStringValue = L10n.string("Research Workspace")
        panel.prompt = L10n.string("Create Workspace")
        panel.message = L10n.string("Choose a location for a new folder. Existing folders and notes will not be overwritten.")
        choosingDestination = true
        panel.begin { response in
            Task { @MainActor in
                choosingDestination = false
                guard response == .OK, let url = panel.url else { return }
                do {
                    try ResearchWorkspaceStarter.create(at: url)
                    await workspace.openFolder(url.path)
                } catch {
                    let alert = NSAlert(error: error)
                    alert.messageText = L10n.string("Unable to Create Workspace")
                    alert.runModal()
                }
            }
        }
    }
}
