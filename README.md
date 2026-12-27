<div align="center">
  <img src="apps/macos/Resources/AppIcon/InkLocus.icon/Assets/locus-mark.svg" width="100" alt="InkLocus icon">
  <h1>InkLocus · 墨域</h1>
  <p>A native, local-first Markdown workspace for writing and research.</p>
  <p><a href="README.zh-CN.md">简体中文</a> · <a href="https://github.com/Zukoch/InkLocus/releases">Download</a> · <a href="https://github.com/Zukoch/InkLocus/issues">Feedback</a> · AGPL-3.0-only</p>
</div>

InkLocus is an independent macOS-focused derivative of [Hortus](https://github.com/groundgrounder/Hortus), retaining its SwiftUI/AppKit interface and shared Rust core. This first public preview builds on Hortus v1.6.0 with research and focused-writing tools.

## Features
- Native Markdown reading and editing, live preview, LaTeX math, Mermaid diagrams, wikilinks, backlinks, search and outline.
- Open a folder of plain Markdown files or a single document.
- Start a research workspace with reusable notes for planning, literature and experiments.
- Five note templates: research plan, literature review, experiment log, meeting notes and daily notes.
- Live source statistics (non-Han words, Han characters and grapheme characters).
- Writing Focus: hide sidebars and the formatting toolbar, then restore them; Option-Command-J.
- Independent InkLocus app identity and local settings, with no automatic migration from Hortus.

## Download and install

**v0.4.0 is an early preview for macOS 26 (Tahoe) or later on Apple Silicon (M-series).** Other platforms and Intel Macs are not tested as InkLocus in this release.

1. Download the ZIP from [Releases](https://github.com/Zukoch/InkLocus/releases).
2. Extract it and move InkLocus.app to Applications.
3. The app is ad-hoc signed, not Apple Developer ID signed or notarized. macOS may block the first launch. Review the source and verify the SHA-256 checksum first; if comfortable, use Apple's per-app approval in System Settings → Privacy & Security, if offered. Do not disable Gatekeeper globally.

The preview is provided without warranty. Keep backups of important writing.

## Quick start

### 1. Open a workspace
Launch InkLocus and choose **Open Folder…** (⌘O) to work with an existing folder of Markdown notes. Alternatively, choose **Open File…** (⇧⌘O) for a single document. Notes remain regular files on disk. Choose a local folder (not an iCloud-synced folder) if you want to keep them exclusively on this Mac.

### 2. Create a research workspace
On the welcome screen choose **New Research Workspace…**, select a parent location and give the new folder a unique name. InkLocus creates four ordinary Markdown files without overwriting existing files:

| File | Purpose |
| --- | --- |
| `00-Start.md` | Linked index and today's tasks |
| `01-Research Plan.md` | Research questions, hypotheses, methods and success criteria |
| `02-Literature Review.md` | Source, argument, evidence and limitations |
| `03-Experiment Log.md` | Dataset, method, parameters, metrics and failure cases |

### 3. Write and navigate
Open a note from the file tree. Double-click the reading view or press ⌘E to switch between reading and editing; ⌘/ toggles plain Markdown source. Press ⌘S to save. The bottom status bar counts non-Han words, Han characters and grapheme characters in the source, including syntax and whitespace. In a folder workspace, choose the status bar's **Writing Focus** or press ⌥⌘J to hide/restore sidebars and formatting controls.

Choose **File → New from Template** (or the template control above the file tree), select a research plan, literature review, experiment log, meeting notes or daily notes, and give the new note a filename. An existing filename is rejected rather than overwritten.

### 4. Try Markdown
Type the following into a disposable note and switch to reading view:

```markdown
# Research diary

- [ ] Read a paper
- [x] Record today's result

**Key finding:** A useful baseline is essential.

Energy formula: $E = mc^2$

[[01-Research Plan]]
```

Wikilinks link to notes by filename; use the outline to jump between headings and backlinks to discover notes that link to the current file. Mermaid diagrams use fenced `mermaid` code blocks.

### Keyboard shortcuts (Mac)

| Shortcut | Action |
| --- | --- |
| ⌘O / ⇧⌘O | Open folder / open file |
| ⌘N / ⇧⌘N | New note / new folder |
| ⌘S | Save |
| ⌘E / ⌘/ | Reading/editing / source mode |
| ⌘P / ⇧⌘F | Quick Open / search all notes (folder workspace) |
| ⌥⌘J | Writing Focus (folder workspace) |
| ⇧⌘D | Focus selected Mermaid diagram when available |

### Troubleshooting and feedback
- If macOS blocks launch, confirm the archive checksum and review the installation note above. Do not disable system security globally. To verify a downloaded ZIP with the adjacent checksum file, open Terminal in its folder and run `shasum -c SHA256SUMS.txt`.
- If a new workspace name already exists, choose another name or open the existing folder. Keep independent backups of important notes.
- Report issues via GitHub Issues with the app version, macOS version, chip, steps to reproduce, and a synthetic example.

## Build from source
Requires macOS 26+, Apple Silicon, Xcode with the macOS SDK and a stable Rust toolchain installed via rustup. The tested build uses Xcode 26.6 (Swift 6.3.3) and Rust 1.101.0.

```sh
git clone https://github.com/Zukoch/InkLocus.git
cd InkLocus
CARGO_BUILD_JOBS=2 ./tools/build-macos.sh --inklocus
open build/InkLocus.app
```

The build produces a locally ad-hoc-signed app with license and third-party notices. The default upstream build command still builds Hortus.

## Privacy and contribution
Notes are stored as ordinary local files. InkLocus adds no cloud sync or telemetry. Optional inherited AI integrations and external CLI agents can transmit context to the service you configure; review their permissions and data policies before use. You do not need an AI account to use the editor.

Feedback, bug reports and pull requests are welcome. Please use synthetic example notes rather than personal documents, API keys or private data. For details of inherited features, see the [original Hortus documentation](https://github.com/groundgrounder/Hortus).

## License and attribution
InkLocus is a modified version of Hortus by its original contributors, based on the v1.6.0-era source at commit `34513f8`. Original copyright notices, Git history, and third-party licenses are preserved. InkLocus changes are released under **GNU AGPL-3.0-only**; see [LICENSE](LICENSE). Contributions are accepted under the same license. Sample notes, fonts and other third-party assets retain their respective licenses. The complete corresponding source of this preview is available in this repository at the release tag. The original project is not responsible for this unofficial derivative.
