<div align="center">
  <img src="apps/macos/Resources/AppIcon/InkLocus.icon/Assets/locus-mark.svg" width="100" alt="InkLocus icon">
  <h1>InkLocus · 墨域</h1>
  <p>A native, local-first Markdown workspace for writing and research.</p>
  <p><a href="README.zh-CN.md">简体中文</a> · <a href="https://github.com/Zukoch/InkLocus/releases">Download</a> · <a href="https://github.com/Zukoch/InkLocus/issues">Feedback</a> · AGPL-3.0-only</p>
</div>

InkLocus is a native, local-first Markdown workspace designed for research, knowledge management, and focused writing. Its SwiftUI/AppKit interface and Rust core keep writing fast and files accessible as ordinary Markdown.

## Version status

**The default source branch is now v0.5.0, an experimental compatibility and multilingual UI preview.** The current downloadable release remains **v0.4.0** (macOS 26+ on Apple Silicon); no v0.5 installer has been published.

| Source preview | Verification |
| --- | --- |
| macOS 26 (Apple Silicon) | v0.5 full local build, three cold launches and English/Chinese/Russian resource checks passed; Chinese and Russian UI observed. |
| macOS 15 (Apple Silicon) | Latest v0.5 build, classic icon, all three language resources, three background cold launches and five feature smoke checks [passed in GitHub Actions](https://github.com/Zukoch/InkLocus/actions/runs/52131251153/attempts/3) on macOS 15.8.3 ARM64. Full interactive regression remains pending. |
| macOS 14 (Apple Silicon) | App and CLI deployment target 14.0 verified; actual runtime not yet tested. |
| macOS 12/13 and Intel | Not verified or supported by this preview. |

See the [compatibility preview](docs/macos14-preview.md) for limitations and test results.

## Features
- English, Simplified Chinese and Russian interface in the v0.5 source preview.
- Native Markdown reading and editing, live preview, LaTeX math, Mermaid diagrams, wikilinks, backlinks, search and outline.
- Open a folder of plain Markdown files or a single document.
- Start a research workspace with reusable notes for planning, literature and experiments.
- Five note templates: research plan, literature review, experiment log, meeting notes and daily notes.
- Live source statistics (non-Han words, Han characters and grapheme characters).
- Writing Focus: hide sidebars and the formatting toolbar, then restore them; Option-Command-J.
- Local settings and an independent application identity, with no automatic migration from other applications.

## Download and install

**The current downloadable v0.4.0 is an early preview for macOS 26 (Tahoe) or later on Apple Silicon (M-series).** Other platforms and Intel Macs are not tested as InkLocus in this release.

1. Download the ZIP from [Releases](https://github.com/Zukoch/InkLocus/releases).
2. Extract it and move InkLocus.app to Applications.
3. The app is ad-hoc signed, not Apple Developer ID signed or notarized. macOS may block the first launch. Review the source and verify the SHA-256 checksum first; if comfortable, use Apple's per-app approval in System Settings → Privacy & Security, if offered. Do not disable Gatekeeper globally.

The preview is provided without warranty. Keep backups of important writing.

## Interface language (v0.5 preview)

The app follows the system language. To select English, 简体中文 or Русский for InkLocus alone, open System Settings → General → Language & Region → Applications, add InkLocus, select the language and reopen it. Markdown contents are not translated. See [interface languages](docs/ui-languages.md).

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
Build the v0.5 source preview on Apple Silicon with Xcode 26.x and a stable Rust toolchain installed via rustup. The current revision was built on macOS 26 using Xcode 26.6 (Swift 6.3.3) and Rust 1.101.0. The current code revision also built and passed automated smoke tests on macOS 15.8.3 using Xcode 26.3. Do not treat the deployment target as confirmation of runtime support.

```sh
git clone https://github.com/Zukoch/InkLocus.git
cd InkLocus
CARGO_BUILD_JOBS=2 SWIFT_BUILD_JOBS=2 ./tools/build-macos.sh --inklocus
open build/InkLocus-compat14.app
```

The build produces a locally ad-hoc-signed app with license and third-party notices. Use the `--inklocus` option for the branded application.

## Privacy and contribution
Notes are stored as ordinary local files. InkLocus adds no cloud sync or telemetry. Optional inherited AI integrations and external CLI agents can transmit context to the service you configure; review their permissions and data policies before use. You do not need an AI account to use the editor.

Feedback, bug reports and pull requests are welcome. Please use synthetic example notes rather than personal documents, API keys or private data. For technical background and original-source references, see [Attribution and source provenance](NOTICE.md).

## License and attribution
InkLocus is distributed under **GNU AGPL-3.0-only** ([LICENSE](LICENSE)). It is a modified version of existing open-source software, with changes made on December 27, 2026. Original copyright notices and third-party licenses are preserved; the original Git history remains available on the `main` branch and v0.4.0 release tag. Contributions use the same license; bundled assets retain their respective licenses. Corresponding source is available at the release tag. See [Attribution and source provenance](NOTICE.md) for the original project, source revision and notices.
