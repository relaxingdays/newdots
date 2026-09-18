---
created: "2026-09-14"
last_edited: "2026-09-14"
complexity: low
---

# Cavekit: notetaking

## Scope
Org-based note-taking: an Org-mode base, networked notes via `org-roam`, and PDF
export through Typst. Builds on the [foundation](cavekit-foundation.md) UX layer
and shares Typst tooling with [programming](cavekit-programming.md)'s `lang-typst`.

Each requirement is one feature, delivered as a `features/<name>.nix`
(`{ enable; deps ? []; packages = epkgs: [...]; binaries ? pkgs: [...]; }`) +
`emacs/lisp/init-<name>.el` pair, registered manually in `features/default.nix`
(see [nix-integration](cavekit-nix-integration.md) R1). Feature `deps` below are
other feature names.

## Requirements

### R1: org
**Description:** The Org-mode base: capture, agenda, TODO keywords, and sane Org
defaults. The substrate the other two features extend.
**Acceptance Criteria:**
- [ ] `org` (built into Emacs 30) is configured; `init-org` loads without error and `(provide 'init-org)`.
- [ ] `org-capture` is available and at least one capture template is defined.
- [ ] `org-capture` is idle-preloaded (e.g. a `run-with-idle-timer` that `(require 'org-capture)` shortly after startup) so the **first** `SPC o c` opens with low latency — Org is not loaded lazily on first capture. Startup itself stays fast (preload is on idle, not eager).
- [ ] **Web capture templates** are defined for the browsing feature (see [browsing](cavekit-browsing.md) R4): a "web link" template (page as an entry with its stored link) and a "web quote" template (selected region as a quote + link). `ol-eww`/`org-eww` is loaded so eww pages provide a store-link (URL + title).
- [ ] `org-agenda` is available and its agenda file source is configured (a defined `org-agenda-files` location).
- [ ] TODO keyword workflow is configured (`org-todo-keywords` set beyond the bare default).
- [ ] Sane Org display/edit defaults are applied (e.g. source-block editing / indentation behavior configured, not left at raw defaults).
- [ ] `deps` = `[]`.
**Dependencies:** none. Cross-kit: builds on [foundation](cavekit-foundation.md) UX layer.

### R2: org-roam
**Description:** Networked notes via `org-roam`: SQLite-backed backlinks buffer,
node graph, and capture/dailies.
**Acceptance Criteria:**
- [ ] Enabled closure includes `epkgs.org-roam`.
- [ ] `init-org-roam` loads without error and `(provide 'init-org-roam)`.
- [ ] `org-roam-directory` is configured and `org-roam-db-autosync-mode` (or equivalent) is active so the backlinks database stays in sync.
- [ ] The backlinks buffer (`org-roam-buffer`) shows backlinks for a node, and node creation/finding (`org-roam-node-find` / `org-roam-node-insert`) is available.
- [ ] Capture and dailies (`org-roam-capture` / `org-roam-dailies-capture-today`) are available.
- [ ] SQLite backing works via org-roam's bundled emacsql; if a standalone `sqlite` binary is required by the chosen backend, it is declared via the `binaries` field (nix-integration R5) — otherwise no extra binary is declared.
- [ ] `deps` = `[ org ]`.
**Dependencies:** org (R1). Cross-kit: [nix-integration](cavekit-nix-integration.md) R5 (only if a `sqlite` binary is needed).

### R3: org-typst
**Description:** An `ox-typst` export backend so Org documents export to PDF via
Typst instead of LaTeX. Reuses the `typst` compiler binary declared by
programming/lang-typst (not `tinymist`, which is LSP-only).
**Acceptance Criteria:**
- [ ] Enabled closure includes `epkgs.ox-typst`.
- [ ] `init-org-typst` loads without error and `(provide 'init-org-typst)`.
- [ ] The `ox-typst` export backend is registered so `org-export-dispatch` offers a Typst / Typst-to-PDF target.
- [ ] Exporting an Org buffer produces PDF via Typst (not LaTeX); no LaTeX toolchain is required for this path.
- [ ] Declares the `typst` binary via the `binaries` field (nix-integration R5); this is the **same** `typst` compiler declared by programming/lang-typst (R7) — enabling both yields a single deduplicated `typst` entry (nix-integration R5 dedup).
- [ ] `deps` = `[ org ]`.
**Dependencies:** org (R1). Cross-kit: [programming](cavekit-programming.md) R7 (`lang-typst`) — shares the `typst` compiler binary; [nix-integration](cavekit-nix-integration.md) R5 (binary resolution + dedup).

## Out of Scope
- General-purpose LSP, tree-sitter, git, or per-language programming support (see [programming](cavekit-programming.md)); Typst here is only an Org *export target*, not a code-editing language.
- Completion UI, Evil/leader infrastructure, themes, file manager (see [foundation](cavekit-foundation.md)).
- The startup bootstrap and module loader (see [config-core](cavekit-config-core.md)).
- The Nix registry/resolver mechanics and the `binaries` schema itself (see [nix-integration](cavekit-nix-integration.md)).

## Cross-References
- See also: [cavekit-programming.md](cavekit-programming.md) — `lang-typst` (R7) declares the `typst` compiler binary this kit's `org-typst` (R3) reuses (deduplicated by nix-integration R5); `tinymist` (LSP) is lang-typst-only.
- See also: [cavekit-foundation.md](cavekit-foundation.md) — the shared editor UX layer these notes are edited within.
- See also: [cavekit-nix-integration.md](cavekit-nix-integration.md) — registry (R1) that installs these packages and R5 that resolves any declared binaries.
- See also: [cavekit-config-core.md](cavekit-config-core.md) — loader/bootstrap that requires these `init-<feature>` modules.

## Validation Notes
- Checkable in-sandbox: package presence in the enabled closure and dep ordering (`nix-instantiate` / eval), and per-feature clean load, capture/agenda/keyword configuration, and export-backend registration via `emacs --batch`.
- Requires a real `home-manager switch` to fully verify: an actual Org-to-Typst PDF export (needs `typst` on `PATH`, R3), org-roam DB autosync against a real notes directory (R2), and shared-binary deduplication when both `org-typst` and `lang-typst` are enabled.

## Changelog
- 2026-09-14: Initial draft (org, org-roam, org-typst).
