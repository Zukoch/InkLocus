# InkLocus macOS 14 compatibility preview

The v0.5 default source branch is an experimental compatibility preview targeting macOS 14.0+ on Apple Silicon. It is not a new binary release or a claim of full interactive compatibility on macOS 14 or 15. The downloadable v0.4.0 release remains unchanged.

### Verification status

- macOS 26: latest complete native build, signed package, CLI, three background cold launches with synthetic notes, localization resource equality and deployment-target checks passed on the development Mac.
- macOS 15.8.3 ARM64: the [base compatibility run](https://github.com/Zukoch/InkLocus/actions/runs/52117290672) completed native build, three background cold launches and five feature smoke checks. The first combined language run encountered an Xcode asset compiler failure; the fix uses the approved classic ICNS. After two runner-capacity cancellations, the [third attempt of the latest combined run](https://github.com/Zukoch/InkLocus/actions/runs/52131251153/attempts/3) passed on December 28, 2026 using Xcode 26.3, testing code revision `f24a1efdd47ff8b882c1ca7466d91565f6bc9504` (identical application, Rust, build and CI sources to the default preview). It validated the complete native build, classic icon, signature and CLI, 724 compiled entries in each of the three languages, App and CLI Mach-O minimum OS 14.0, empty/folder/standalone background cold launches, five feature smoke checks and unchanged dependency locks. Full interactive regression remains pending.
- macOS 14: deployment target verified for both executable and CLI, actual runtime not tested. No verified support for macOS 12/13 or Intel.
- No full interactive regression on an older OS has been completed.

Build from the default branch:

```sh
CARGO_BUILD_JOBS=2 SWIFT_BUILD_JOBS=2 ./tools/build-macos.sh --inklocus
python3 -B tools/test-macos14-contract.py
python3 -B tools/test-macos14-app.py
python3 -B tools/test-ui-localization.py build/InkLocus-compat14.app
python3 -B tools/test-inklocus-icon.py
```

The build produces `build/InkLocus-compat14.app`, leaving the previous application intact. The binary and embedded CLI both target macOS 14.0; the bundle is ad-hoc signed, not notarized. On systems before macOS 26, ordinary opaque native surfaces replace Liquid Glass and sidebar tools can still be relocated via context menus rather than the newest drag-session controls. macOS 14 uses a legacy geometry-based timeline scroll path.

Before a public compatibility release, complete interactive validation of the actual app on macOS 14 and 15: launch/download behavior, open a synthetic folder and standalone file, edit and save, reopen, render math and Mermaid, create each template, check statistics and focus mode, panel relocation, settings and optional Agent scrolling. On macOS 12/13 and Intel Macs, full adaptation and independent builds remain separate work.

### Compatibility icon packaging

On pre-macOS 26 build hosts, InkLocus packages the classic ICNS exported from its existing Icon Composer design. This avoids invoking the macOS 26 asset runtime on older build hosts. The original SVG and Icon Composer source remain in the repository; macOS 26 builds still compile the modern asset catalog. Use `INKLOCUS_CLASSIC_ICON=1` to exercise the classic packaging path on a newer Mac.
