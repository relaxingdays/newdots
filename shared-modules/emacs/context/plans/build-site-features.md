---
created: "2026-09-14"
last_edited: "2026-09-14"
---

# Build Site — Features

18 tasks across 3 tiers from 4 kits (nix-integration R5, foundation, programming, notetaking): implements the per-feature `binaries` resolution (R5) plus all 15 feature modules, each a `features/<name>.nix` + `emacs/lisp/init-<name>.el` + `features/default.nix` import wired together.

## Tier 0 — No Dependencies (Start Here)

The R5 resolver gate plus every feature that has no `deps`, declares no `binaries`, and registers no leader keys.

| Task | Title | Cavekit | Requirement | Effort |
|------|-------|---------|-------------|--------|
| T-001 | R5 binaries: resolver collection + dedup + `home.packages` wiring | nix-integration | R5 | M |
| T-002 | foundation/evil: modal layer + shared `general.el` leader-definer | foundation | R3 | M |
| T-003 | foundation/editing: project/which-key/electric-pair + edit defaults | foundation | R2 | M |
| T-004 | foundation/appearance: theme families + catppuccin-mocha + chrome | foundation | R4 | M |
| T-005 | foundation/completion: vertico/orderless/marginalia/consult/corfu/cape/embark + posframe | foundation | R1 | M |
| T-006 | programming/eglot: LSP client + auto-start hooks + corfu routing | programming | R1 | M |
| T-007 | programming/treesit: grammar management + `*-ts-mode` remap | programming | R2 | M |
| T-008 | programming/lang-elisp: emacs-lisp-mode conventions (no pkg, no binary) | programming | R6 | S |
| T-009 | notetaking/org: capture/agenda/TODO/display defaults | notetaking | R1 | M |

## Tier 1 — Depends on Tier 0

| Task | Title | Cavekit | Requirement | blockedBy | Effort |
|------|-------|---------|-------------|-----------|--------|
| T-010 | foundation/completion leader keys (`SPC ff/fg/fb/ft`) + ripgrep binary | foundation | R1 | T-005, T-002, T-001 | S |
| T-011 | foundation/dired: dirvish frontend + guarded `SPC d` | foundation | R5 | T-002 | S |
| T-012 | programming/magit: porcelain + git binary + guarded `SPC g` | programming | R3 | T-002, T-001 | S |
| T-013 | programming/devshell: envrc/direnv buffer-local env + direnv binary | programming | R4 | T-001 | S |
| T-014 | programming/lang-nix: nix-ts-mode + nixd (eglot) + nixd binary | programming | R5 | T-006, T-007, T-001 | M |
| T-015 | programming/lang-typst: typst-ts-mode + tinymist + preview + `SPC p` + tinymist/typst binaries | programming | R7 | T-006, T-007, T-002, T-001 | M |
| T-016 | notetaking/org-roam: SQLite backlinks + capture/dailies | notetaking | R2 | T-009, T-001 | M |
| T-017 | notetaking/org-typst: ox-typst PDF export backend + typst binary | notetaking | R3 | T-009, T-001 | S |

## Tier 2 — Depends on Tier 1

| Task | Title | Cavekit | Requirement | blockedBy | Effort |
|------|-------|---------|-------------|-----------|--------|
| T-018 | R5 dedup validation: enable lang-typst + org-typst, assert single `typst` entry | nix-integration | R5 (dedup) | T-015, T-017 | S |

## Summary

| Tier | Tasks | Effort breakdown |
|------|-------|------------------|
| Tier 0 | 9 | 8×M, 1×S |
| Tier 1 | 8 | 3×M, 5×S |
| Tier 2 | 1 | 1×S |

Total: 18 tasks, 3 tiers.

## Coverage Matrix

Every acceptance criterion from nix-integration R5, foundation, programming, and notetaking maps to at least one task. Criteria that require a real `home-manager switch` (PATH binaries, GUI posframe, live LSP, PDF export, live preview, real-dir autosync) are COVERED by a task that documents the deferred check — they are not GAPs.

| Cavekit | Req | Criterion (abbreviated) | Task(s) | Status |
|---------|-----|-------------------------|---------|--------|
| nix-integration | R5 | Optional `binaries = pkgs: [...]`, defaults to empty when omitted | T-001 | COVERED |
| nix-integration | R5 | Only enabled+dep-closure features contribute binaries | T-001 | COVERED |
| nix-integration | R5 | Feature with no binaries contributes nothing to result | T-001 | COVERED |
| nix-integration | R5 | Single combined `resolved.binaries` exposed (consistent with `packages`) | T-001 | COVERED |
| nix-integration | R5 | Combined result deduplicated (binary from 2 features appears once) | T-001, T-018 | COVERED |
| nix-integration | R5 | Result suitable for `home.packages` (binaries on PATH after activation) | T-001 | COVERED (PATH deferred to switch) |
| foundation | R1 | Closure: vertico/orderless/marginalia/consult/corfu/cape/embark/vertico-posframe | T-005 | COVERED |
| foundation | R1 | `init-completion` loads + `(provide 'init-completion)` | T-005 | COVERED |
| foundation | R1 | Minibuffer vertical (`vertico-mode` active) | T-005 | COVERED |
| foundation | R1 | `completion-styles` includes `orderless` (fuzzy) | T-005 | COVERED |
| foundation | R1 | `marginalia-mode` active (annotations) | T-005 | COVERED |
| foundation | R1 | `corfu` popup active + `cape` capfs as sources | T-005 | COVERED |
| foundation | R1 | `consult` commands with live preview (buffer/ripgrep/line) | T-005 | COVERED |
| foundation | R1 | `embark-act` bound, acts on candidate | T-005 | COVERED |
| foundation | R1 | GUI palette via vertico-posframe; terminal falls back to minibuffer | T-005 | COVERED (GUI posframe deferred to switch) |
| foundation | R1 | Guarded leader keys `SPC ff/fg/fb/ft` when definer available | T-010 | COVERED |
| foundation | R1 | Declares `ripgrep` binary; `rg` on PATH after activation | T-010 | COVERED (PATH deferred to switch) |
| foundation | R2 | Closure: project.el + which-key + electric-pair support | T-003 | COVERED |
| foundation | R2 | `init-editing` loads + `(provide 'init-editing)` | T-003 | COVERED |
| foundation | R2 | `which-key-mode` active | T-003 | COVERED |
| foundation | R2 | `electric-pair-mode` active | T-003 | COVERED |
| foundation | R2 | Indent 2 spaces, no tabs (`indent-tabs-mode` nil, `tab-width`/`standard-indent` 2) | T-003 | COVERED |
| foundation | R2 | Smartcase search (`case-fold-search` configured) | T-003 | COVERED |
| foundation | R2 | Code folding OFF by default | T-003 | COVERED |
| foundation | R2 | Whitespace/final-newline-on-save niceties active | T-003 | COVERED |
| foundation | R3 | Closure: evil/evil-collection/evil-surround/evil-commentary/general | T-002 | COVERED |
| foundation | R3 | `init-evil` loads + `(provide 'init-evil)` | T-002 | COVERED |
| foundation | R3 | `evil-mode` active (buffers start in Evil state) | T-002 | COVERED |
| foundation | R3 | `SPC` leader in normal/visual/motion only (not insert/emacs) | T-002 | COVERED |
| foundation | R3 | Shared leader-definer provided + exported for other features | T-002 | COVERED |
| foundation | R3 | Global binds `SPC w` -> save, `SPC q` -> quit | T-002 | COVERED |
| foundation | R3 | `;`/`:` swapped (`;` -> evil-ex, `:` -> repeat find) | T-002 | COVERED |
| foundation | R3 | evil-collection loads per-major-mode lazily (not eager global init) | T-002 | COVERED |
| foundation | R3 | evil-surround + evil-commentary operators available | T-002 | COVERED |
| foundation | R4 | Closure: ef-themes/doom-themes/catppuccin-theme/doom-modeline/rainbow-delimiters; modus available | T-004 | COVERED |
| foundation | R4 | `init-appearance` loads + `(provide 'init-appearance)` | T-004 | COVERED |
| foundation | R4 | `catppuccin-mocha` active after startup | T-004 | COVERED |
| foundation | R4 | Theme applied early (no flash-of-unstyled-frame) | T-004 | COVERED (real-frame flash deferred to switch) |
| foundation | R4 | Only active variant loaded; other families available but not enabled | T-004 | COVERED |
| foundation | R4 | `doom-modeline-mode` active | T-004 | COVERED |
| foundation | R4 | Line numbers relative (`display-line-numbers` = relative) | T-004 | COVERED |
| foundation | R4 | `hl-line-mode` highlights current line | T-004 | COVERED |
| foundation | R4 | `rainbow-delimiters-mode` in programming buffers | T-004 | COVERED |
| foundation | R5 | Closure: dirvish | T-011 | COVERED |
| foundation | R5 | `init-dired` loads + `(provide 'init-dired)` | T-011 | COVERED |
| foundation | R5 | dirvish active dired frontend (override-dired-mode, preview, editable dirs) | T-011 | COVERED |
| foundation | R5 | Guarded `SPC d` opens dirvish at buffer dir; loads clean without evil | T-011 | COVERED |
| foundation | R5 | `SPC d` is leader binding distinct from Evil `d` operator | T-011 | COVERED |
| programming | R1 | eglot configured; `init-eglot` loads + `(provide 'init-eglot)` | T-006 | COVERED |
| programming | R1 | `eglot-ensure` added to configured LSP major-mode hooks | T-006 | COVERED |
| programming | R1 | eglot completions surface through corfu (capf in cape/corfu stack) | T-006 | COVERED (live LSP deferred to switch) |
| programming | R1 | Declares no binary (`binaries` omitted/empty) | T-006 | COVERED |
| programming | R2 | `init-treesit` loads + `(provide 'init-treesit)` | T-007 | COVERED |
| programming | R2 | `major-mode-remap-alist` maps legacy modes to `*-ts-mode` | T-007 | COVERED |
| programming | R2 | Grammars managed/available (no missing-grammar error) | T-007 | COVERED (grammar-at-runtime deferred to switch) |
| programming | R2 | Opening configured-language file yields `*-ts-mode` major-mode | T-007 | COVERED (deferred to switch) |
| programming | R3 | Closure: magit | T-012 | COVERED |
| programming | R3 | `init-magit` loads + `(provide 'init-magit)` | T-012 | COVERED |
| programming | R3 | Declares `git` binary; `git` on PATH after activation | T-012 | COVERED (PATH deferred to switch) |
| programming | R3 | Guarded `SPC g` opens magit-status; loads clean without evil | T-012 | COVERED |
| programming | R4 | Closure: envrc | T-013 | COVERED |
| programming | R4 | `init-devshell` loads + `(provide 'init-devshell)` | T-013 | COVERED |
| programming | R4 | `envrc-global-mode` active | T-013 | COVERED |
| programming | R4 | Applied env is buffer-local (exec-path/process-environment scoped) | T-013 | COVERED (real .envrc deferred to switch) |
| programming | R4 | Declares `direnv` binary; `direnv` on PATH | T-013 | COVERED (PATH deferred to switch) |
| programming | R4 | Project `.envrc` (use flake) -> eglot/compile sees devshell tools | T-013 | COVERED (deferred to switch) |
| programming | R5 | Closure: nix-ts-mode | T-014 | COVERED |
| programming | R5 | `init-lang-nix` loads + `(provide 'init-lang-nix)` | T-014 | COVERED |
| programming | R5 | Opening `.nix` activates nix-ts-mode (via R2) | T-014 | COVERED (deferred to switch) |
| programming | R5 | eglot auto-starts in nix-ts-mode with nixd (via R1) | T-014 | COVERED (live LSP deferred to switch) |
| programming | R5 | Declares `nixd` binary as global fallback (devshell may override) | T-014 | COVERED (PATH deferred to switch) |
| programming | R5 | `deps = [ eglot, treesit ]` | T-014 | COVERED |
| programming | R6 | `init-lang-elisp` loads + `(provide 'init-lang-elisp)` | T-008 | COVERED |
| programming | R6 | Configures emacs-lisp-mode conventions; no third-party pkg, no binary | T-008 | COVERED |
| programming | R6 | `deps = []` | T-008 | COVERED |
| programming | R7 | Closure: typst-ts-mode + preview package | T-015 | COVERED |
| programming | R7 | `init-lang-typst` loads + `(provide 'init-lang-typst)` | T-015 | COVERED |
| programming | R7 | Opening `.typ` activates typst-ts-mode (via R2) | T-015 | COVERED (deferred to switch) |
| programming | R7 | eglot auto-starts in typst-ts-mode with tinymist (via R1) | T-015 | COVERED (live LSP deferred to switch) |
| programming | R7 | Declares `tinymist` + `typst` binaries; both on PATH | T-015 | COVERED (PATH deferred to switch) |
| programming | R7 | Guarded `SPC p` toggles Typst live preview; loads clean without evil | T-015 | COVERED (live preview deferred to switch) |
| programming | R7 | `deps = [ eglot, treesit ]` | T-015 | COVERED |
| notetaking | R1 | org configured; `init-org` loads + `(provide 'init-org)` | T-009 | COVERED |
| notetaking | R1 | `org-capture` available + at least one template defined | T-009 | COVERED |
| notetaking | R1 | `org-agenda` available + `org-agenda-files` configured | T-009 | COVERED |
| notetaking | R1 | TODO workflow (`org-todo-keywords` beyond default) | T-009 | COVERED |
| notetaking | R1 | Sane Org display/edit defaults applied | T-009 | COVERED |
| notetaking | R1 | `deps = []` | T-009 | COVERED |
| notetaking | R2 | Closure: org-roam | T-016 | COVERED |
| notetaking | R2 | `init-org-roam` loads + `(provide 'init-org-roam)` | T-016 | COVERED |
| notetaking | R2 | `org-roam-directory` configured + db-autosync-mode active | T-016 | COVERED (real-dir autosync deferred to switch) |
| notetaking | R2 | Backlinks buffer + node-find/node-insert available | T-016 | COVERED |
| notetaking | R2 | Capture + dailies (roam-capture / dailies-capture-today) available | T-016 | COVERED |
| notetaking | R2 | SQLite via bundled emacsql; declare `sqlite` binary only if backend needs it | T-016 | COVERED |
| notetaking | R2 | `deps = [ org ]` | T-016 | COVERED |
| notetaking | R3 | Closure: ox-typst | T-017 | COVERED |
| notetaking | R3 | `init-org-typst` loads + `(provide 'init-org-typst)` | T-017 | COVERED |
| notetaking | R3 | ox-typst backend registered (`org-export-dispatch` offers Typst/PDF) | T-017 | COVERED |
| notetaking | R3 | Export produces PDF via Typst (not LaTeX); no LaTeX toolchain | T-017 | COVERED (PDF export deferred to switch) |
| notetaking | R3 | Declares `typst` binary — same as lang-typst; both enabled -> single deduped entry | T-017, T-018 | COVERED |
| notetaking | R3 | `deps = [ org ]` | T-017 | COVERED |

Coverage: 101/101 criteria (100%).

## Dependency Graph

```mermaid
graph LR
    T-001 --> T-010
    T-001 --> T-012
    T-001 --> T-013
    T-001 --> T-014
    T-001 --> T-015
    T-001 --> T-016
    T-001 --> T-017
    T-002 --> T-010
    T-002 --> T-011
    T-002 --> T-012
    T-002 --> T-015
    T-003
    T-004
    T-005 --> T-010
    T-006 --> T-014
    T-006 --> T-015
    T-007 --> T-014
    T-007 --> T-015
    T-008
    T-009 --> T-016
    T-009 --> T-017
    T-015 --> T-018
    T-017 --> T-018
```
