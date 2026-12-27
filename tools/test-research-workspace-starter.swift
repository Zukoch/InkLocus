import Foundation

@main
struct ResearchWorkspaceStarterSmoke {
    static func main() throws {
        let fm = FileManager.default
        let root = fm.temporaryDirectory.appendingPathComponent("hortus-starter-\(UUID().uuidString)", isDirectory: true)
        try fm.createDirectory(at: root, withIntermediateDirectories: false)
        defer { try? fm.removeItem(at: root) }

        let fresh = root.appendingPathComponent("Research Workspace", isDirectory: true)
        try ResearchWorkspaceStarter.create(at: fresh)
        let names = try fm.contentsOfDirectory(atPath: fresh.path).sorted()
        let expected = ["00-Start.md", "01-Research Plan.md", "02-Literature Review.md", "03-Experiment Log.md"]
        precondition(names == expected)
        for name in names {
            let text = try String(contentsOf: fresh.appendingPathComponent(name), encoding: .utf8)
            precondition(text.hasPrefix("# ") && !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }

        let sentry = fresh.appendingPathComponent("01-Research Plan.md")
        try "Do not overwrite".write(to: sentry, atomically: true, encoding: .utf8)
        do {
            try ResearchWorkspaceStarter.create(at: fresh)
            fatalError("Creation must reject an existing directory")
        } catch {
            let text = try String(contentsOf: sentry, encoding: .utf8)
            precondition(text == "Do not overwrite")
        }
        let existingFile = root.appendingPathComponent("existing")
        try "keep".write(to: existingFile, atomically: true, encoding: .utf8)
        do {
            try ResearchWorkspaceStarter.create(at: existingFile)
            fatalError("Creation must reject an existing file")
        } catch {
            let text = try String(contentsOf: existingFile, encoding: .utf8)
            precondition(text == "keep")
        }
        print("PASS: new workspace, four UTF-8 notes, no overwrite")
    }
}
