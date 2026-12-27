# InkLocus macOS 14 compatibility preview

The v0.5 default source branch is an experimental compatibility preview targeting macOS 14.0+ on Apple Silicon. It is not a new binary release or a claim that macOS 14/15 runtime verification is complete. The downloadable v0.4.0 release remains unchanged.

### Verification status

- macOS 26: latest complete native build, signed package, CLI, three background cold launches with synthetic notes, localization resource equality and deployment-target checks passed on the development Mac.
- macOS 15.8.3 ARM64: the [base compatibility run](https://github.com/Zukoch/InkLocus/actions/runs/52117290672) completed native build, three background cold launches and five feature smoke checks. The first combined language run encountered an Xcode asset compiler failure; the fix uses the approved classic ICNS. The [latest combined run](https://github.com/Zukoch/InkLocus/actions/runs/52131251153) was cancelled in the queue twice due to ARM64 runner capacity, before executing any tests. The latest revision is therefore not yet runtime-verified on macOS 15.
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

Before a public release, validate the actual app on macOS 14 and 15: launch/download behavior, open a synthetic folder and standalone file, edit and save, reopen, render math and Mermaid, create each template, check statistics and focus mode, panel relocation, settings and optional Agent scrolling. On macOS 12/13 and Intel Macs, full adaptation and independent builds remain separate work.

### Compatibility icon packaging

On pre-macOS 26 build hosts, InkLocus packages the classic ICNS exported from its existing Icon Composer design. This avoids invoking the macOS 26 asset runtime on older build hosts. The original SVG and Icon Composer source remain in the repository; macOS 26 builds still compile the modern asset catalog. Use `INKLOCUS_CLASSIC_ICON=1` to exercise the classic packaging path on a newer Mac.
