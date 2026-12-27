# Research Workspace Implementation Plan

**Goal:** Add a native local-first welcome and safe research starter.

**Architecture:** Keep the existing vault and single-file routes; isolate file creation in ResearchWorkspaceStarter and the welcome design in ResearchWelcomeView.

**Tech Stack:** SwiftUI, AppKit, Foundation, native filesystem, existing Rust core.

- [x] Add and run tools/test-research-workspace-starter.swift against the starter API.
- [x] Implement ResearchWorkspaceStarter.create(at:) using exclusive directory and file creation.
- [x] Pass the standalone test suite.
- [x] Implement the welcome view and explicit destination picker; remove only the old welcome view from EditorView.swift.
- [x] Add localized strings; check the JSON catalog and preserve original baseline bundle.
- [x] Build and codesign the app, then verify startup and the welcome screen.

## Verification
- Standalone starter smoke tests passed for a new folder, four UTF-8 notes, and refusal to overwrite existing files or directories.
- Release arm64 build and code-signature verification passed. The original bundle is preserved; the new bundle is build/Hortus-research.app.
- Native UI test created an isolated temporary workspace, opened the guide, switched to editing, appended a test marker, saved, and verified the marker on disk. The accessibility tree exposed the complete note text in reading and editing mode. Native window captures did not show the entire text surface, so visual text rendering is not independently confirmed by the screenshots.
- No public push or release.
