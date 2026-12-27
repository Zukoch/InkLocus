# Writing Tools v0.2

Add a source-statistics bar for both Markdown folder and single-file windows. Count non-Han words, Han characters, and extended grapheme characters including source whitespace; show the definition, not an undocumented rendered-prose estimate. Debounce 350ms and compute from the document's revision-aligned snapshot on its existing serial worker, not stale SwiftUI text or disk. Do not edit the document.

Writing Focus toggles only sidebars in folder windows without modifying the persisted layout. Explicit sidebar or tool reveal exits focus. Add a visible button and a keyboard/menu shortcut. Diagram focus remains separate. Single-file windows keep native outline behavior.

Acceptance: pure count/focus tests pass, actual app build and signature pass, open a disposable multilingual note, verify displayed counts and live update after edit; toggle focus and restore layout. Keep v0.1 and upstream bundles.

## Verification
- Pure tests passed for English/Russian/Han counts, technical tokens, grapheme count, and reversible focus state.
- Release arm64 build and signature verified; bundle build/Hortus-research-v0.2.app.
- Isolated native UI test opened a note containing Hello world Привет мир 中文; status displayed 4 words, 2 Han characters, 26 characters including newline. Appending test 测试 updated counts to 5/4/33 and saved the new text on disk.
- Status button and Option-Command-J both closed the sidebars and restored the original widths; editing toolbar was hidden and restored. Single-file statistics integration compiled, but the separate UI test was stopped when the user began interacting with the application.
- Original and v0.1 bundles remain intact; no public push.
