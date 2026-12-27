# Research Template Library v0.3

Offer five reusable built-in Markdown templates (research plan, literature review, experiment log, meeting notes, daily notes) in the File menu and file-tree header. The existing starter workspace reuses the same three research template bodies. No user note is used as a template, no automatic file creation, no network.

When the user chooses a template, capture the current destination (selected directory, selected note's parent, or root), show the native naming dialog with a unique suggested filename, and create the file with its initial content using the existing vault path validation/exclusive create mechanism. Cancel leaves disk unchanged. An existing name is rejected without overwrite. Open the new note for editing; update the tree and index through the ordinary new-note path.

Acceptance: Rust vault tests verify initial text, nested directory, refusal to overwrite and invalid paths; Swift tests verify five distinct templates; starter regression remains green. Build a separate v0.3 bundle and exercise the real UI, including expected file contents and repeat creation.

## Verification
- All 14 vault integration tests passed, including safe template initial content, duplicate rejection, invalid paths, and normal empty note creation.
- Five-template smoke and existing four-note starter smoke passed.
- Release arm64 build and code-signature verification passed. Build output: build/Hortus-research-v0.3.app.
- In a disposable vault, the file-tree template menu showed all five entries. Experiment Log created and opened in editing mode, with headings and table intact; original sample file remained unchanged. Repeated-creation UI testing stopped when user interaction began; duplicate rejection is covered by the Rust test.
- No public push or release.
