# Research Workspace v0.1

## Intent
A focused local-first Markdown workbench for technical and academic writing, based on Hortus v1.6.0. Preserve the native editor, file format, rendering, local data isolation, licenses, and existing shortcuts.

## First slice
- Redesign the no-vault welcome screen as a restrained, responsive native SwiftUI start page. Offer Open Folder, Open File, and New Research Workspace; keep the six most recent folders.
- New Research Workspace explicitly asks for a destination and folder name. Never modify an existing directory or overwrite a note. Create four ordinary UTF-8 Markdown files: start guide, research plan, literature review, experiment log. Reuse normal vault opening.
- Local only: no automatic uploads, network, account, analytics, new dependency or injected note content into an existing vault. The user chooses where files live; an external sync service may sync that chosen location.
- English and Simplified Chinese welcome UI, bilingual starter prompts. Keep upstream name/license for this local development build.

## Acceptance
- Starter creates exactly four nonempty .md files at a new directory and rejects an existing path without modifying it.
- Native build succeeds and the signed app launches. Welcome actions map to existing open routes or the explicitly chosen starter destination.
- Preserve the original baseline bundle separately, no public git push. Use a disposable folder for checks.
