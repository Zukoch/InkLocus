# InkLocus v0.5 compatibility

Goal: target macOS 14 (Apple Silicon) for an experimental compatibility build without weakening the existing native Markdown and research workflow. Preserve public main, v0.4.0 tag, and original app bundle. Keep macOS 26+ Liquid Glass when APIs exist; use accessible native material / opaque surfaces on older versions. Do not promise macOS 12/13 or Intel support.

Implement on compat/macos14, reusing build caches due to limited disk space. Explicit branded compatibility packaging must output a separate app bundle and never replace the v0.4.0 binary. The Swift packages, Rust deployment target, bundle minimum OS, and executable Mach-O build version must all agree. Keep the existing app icon via the ordinary ICNS fallback. Audit availability diagnostics; replace only APIs introduced after macOS 14. Preserve data storage, templates, editing, search, Mermaid, math and local configuration.

Acceptance: compiler enforces macOS 14 API availability; app and helper Mach-O minimum versions <=14, Info.plist minimum 14, signed package; existing regression smoke tests on the available macOS 26 machine; actual macOS 14 and 15 launch, editing and saving are pending separate machine/VM verification. Do not claim runtime support or publish a stable release before testing actual earlier OS.

## Verification
- Lowered Swift target initially produced real SDK errors for macOS 15+ scoped Mutex, scroll metrics and cursor, and macOS 26+ glass, edge styling, drop sessions and safe area behavior. Implemented availability-checked alternatives; full compatibility build exited 0 with warnings-as-errors.
- The scoped compatibility lock passed 10,000 concurrent updates and released reliably after a thrown error. Research workspace, five templates, writing statistics, app identity and configuration isolation smoke tests passed.
- App and helper both have Mach-O minos 14.0, bundle version 0.5.0 and LSMinimumSystemVersion 14.0, standard ICNS fallback, and strict deep ad-hoc signature verified. The CLI reports inklocus 0.5.0. Separate 35 MB bundle: build/InkLocus-compat14.app. Original v0.4.0 bundle remains target 26.0.
- Three background cold launches on current macOS 26 (empty, vault and standalone) survived without new crash reports or test note alteration, using temporary InkLocus configuration and notes. No actual macOS 14/15 host was available. On pre-26 systems, sidebar panel relocation uses its context menu instead of the modern drag-session behavior; classic opaque surfaces replace Liquid Glass, while macOS 14 uses legacy scroll geometry. Real 14/15 UI, drag/menu, editing, rendering, and save tests remain required.
- No compatibility code or binary was published to the public repository.
