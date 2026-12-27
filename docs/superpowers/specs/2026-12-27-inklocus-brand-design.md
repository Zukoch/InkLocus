# InkLocus v0.4 — independent macOS identity

Brand: InkLocus (墨域); selected icon A, dark graphite square with ivory sheet/coordinate glyph and amber origin. Create a native Icon Composer asset (vector), separate application metadata, executable name, CLI link name, and version 0.4.0. Preserve Hortus v1.6.0 attribution and AGPL-3.0-only full license and third-party notices. Do not select as default file handler, install a CLI symlink, upload or publish anything.

Data isolation: opt-in compiler feature for branded core/CLI uses ~/.config/inklocus, ~/Library/Caches/InkLocus, ~/Library/Application Support/InkLocus, ignores Hortus and MarkNote environment/migration defaults. Respect explicit INKLOCUS_* overrides only; upstream default builds unchanged. macOS UserDefaults keyed by independent bundle ID, API key file separately namespaced (do not copy credentials). Existing notes remain plain Markdown; no migration or changes to original user state.

Acceptance: tests prove legacy paths untouched and branded overrides work; Swift identity test confirms key-store and CLI identity. Build and verify signed InkLocus.app, inspect its actual icon/metadata, launch with isolated test data and validate welcome and About branding. Keep all older bundles.

## Verification
- Brand-specific Rust directory isolation test and upstream default-directory test passed. Independent Swift product identity, CLI identity and credential path tests passed.
- The original vector A-mark compiled successfully as InkLocus.icns; the generated PNG preview was inspected.
- Release build and deep code-signature verification passed. Bundle identifier com.zukochan.inklocus; executable InkLocus; version 0.4.0; helper reports inklocus 0.4.0. Original and previous research bundles remain.
- First normal launch confirmed separate InkLocus process and created independent config and cache directories. The persistent data directory is lazy and was not yet created; its isolated path and secret-store path passed tests. The native window and macOS application menu both showed InkLocus. About-panel UI test was stopped when the user began interacting. No original data was migrated and no CLI symlink, default-handler change, push, or publication was performed.
