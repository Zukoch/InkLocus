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
