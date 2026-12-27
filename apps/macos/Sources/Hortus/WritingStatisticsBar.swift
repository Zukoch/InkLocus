import HortusApple
import SwiftUI

/// A lightweight read-only status strip. The current source comes from the
/// existing document queue because NoteDocument.text may be stale while typing.
@MainActor
struct WritingStatisticsBar: View {
    let document: NoteDocument
    var writingFocus = false
    var onToggleFocus: (() -> Void)? = nil

    @State private var statistics: WritingStatistics?
    @State private var displayedDocument: String?

    private var requestID: String { document.diagramIdentity + "-" + String(document.revision) }

    var body: some View {
        HStack(spacing: 10) {
            if let statistics {
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 10) {
                        Text(L10n.string("Words: %lld", Int64(statistics.words)))
                        Text(L10n.string("Han characters: %lld", Int64(statistics.hanCharacters)))
                        Text(L10n.string("Characters: %lld", Int64(statistics.characters)))
                    }
                    Text(L10n.string("Words: %lld", Int64(statistics.words)) + " · " +
                         L10n.string("Han characters: %lld", Int64(statistics.hanCharacters)))
                    Text(L10n.string("Characters: %lld", Int64(statistics.characters)))
                }
                .accessibilityElement(children: .combine)
                .accessibilityIdentifier("writing-document-statistics")
                .help(L10n.string("Source statistics include Markdown syntax and spaces; Han characters are counted separately from words."))
            } else {
                Text(L10n.string("Counting…"))
            }
            Spacer(minLength: 4)
            if let onToggleFocus {
                Button {
                    onToggleFocus()
                } label: {
                    Label(L10n.string(writingFocus ? "Exit Writing Focus" : "Writing Focus"),
                          systemImage: writingFocus ? "arrow.down.right.and.arrow.up.left" : "arrow.up.left.and.arrow.down.right")
                        .labelStyle(.iconOnly)
                        .padding(.horizontal, 4)
                }
                .buttonStyle(.borderless)
                .accessibilityLabel(L10n.string(writingFocus ? "Exit Writing Focus" : "Writing Focus"))
                .accessibilityIdentifier("writing-focus-toggle")
                .help(L10n.string(writingFocus ? "Exit Writing Focus" : "Writing Focus") + " ⌥⌘J")
            }
        }
        .font(.caption.monospacedDigit())
        .foregroundStyle(.secondary)
        .padding(.horizontal, 14)
        .padding(.vertical, 6)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.bar)
        .task(id: requestID) {
            let identity = document.diagramIdentity
            let revision = document.revision
            if displayedDocument != identity {
                statistics = nil
                displayedDocument = identity
            }
            do {
                try await Task.sleep(for: .milliseconds(350))
                try Task.checkCancellation()
                let result = try await document.io.perform { session in
                    let snapshot = try session.snapshot()
                    return (snapshot.revision, WritingStatistics(source: snapshot.text))
                }
                guard !Task.isCancelled, document.revision == revision,
                      result.0 == revision, displayedDocument == identity else { return }
                statistics = result.1
            } catch {
                if !Task.isCancelled && displayedDocument == identity { statistics = nil }
            }
        }
    }
}
