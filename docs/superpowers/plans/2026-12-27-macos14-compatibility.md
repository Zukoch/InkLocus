# macOS 14 compatibility plan

- [x] Reproduce the deployment-target failure: run the static compatibility contract to verify current min version is 26, then lower the Swift package manifests and build a Swift target against macOS 14, recording actual SDK availability errors.
- [x] Gate post-14 native APIs at their system version, preserving current visual behavior and providing classic native fallbacks for older systems. Iterate compiler diagnostics without suppressing checks.
- [x] Align InkLocus bundle minimum and version, CLI version, Swift/Rust deployment target, and classic ICNS fallback. Package under build/InkLocus-compat14.app, preserve v0.4.0.
- [x] Run compatibility contract and existing isolated research/writing/identity smoke tests; inspect actual Mach-O load commands and signature; launch only after preserving user state. Verify no app code regressions on current macOS.
- [x] Report actual evidence and outstanding real macOS 14/15 verification. Keep source on compatibility branch; no remote publish without verified tests.

Runtime validation on macOS 14/15 is still open; a successful current-macOS cold launch does not establish older runtime compatibility.
