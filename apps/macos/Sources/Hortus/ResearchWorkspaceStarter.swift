import Darwin
import Foundation

/// Creates a new, ordinary Markdown workspace. Existing destinations are never touched.
enum ResearchWorkspaceStarter {
    static func create(at directory: URL) throws {
        guard directory.isFileURL, !directory.path.isEmpty, !directory.lastPathComponent.isEmpty else {
            throw CocoaError(.fileWriteInvalidFileName)
        }

        // mkdir is exclusive: an existing file, directory, or symlink is rejected even
        // if it appears between the save-panel selection and creation.
        guard mkdir(directory.path, 0o700) == 0 else {
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
        }

        // A partial creation is left in place if storage runs out. Never delete or
        // overwrite an existing note, and never write outside the chosen destination.
        for (name, body) in templates {
            try Data(body.utf8).write(to: directory.appendingPathComponent(name), options: .withoutOverwriting)
        }
    }

    private static let templates: [(String, String)] = [
        ("00-Start.md", """
        # Research Workspace · 科研工作台

        A local Markdown workspace for thinking, reading, and experiments.
        这是你的本地科研工作区，所有内容都是普通 Markdown 文件。

        - [[01-Research Plan]] — 研究计划
        - [[02-Literature Review]] — 文献阅读
        - [[03-Experiment Log]] — 实验记录

        ## Today · 今日

        - [ ] Write the next concrete research question.
        - [ ] Record one finding, including a source or evidence.
        - [ ] Back up important work when needed.

        """),
        ("01-Research Plan.md", ResearchTemplate.researchPlan.body),
        ("02-Literature Review.md", ResearchTemplate.literatureReview.body),
        ("03-Experiment Log.md", ResearchTemplate.experimentLog.body),
    ]
}
