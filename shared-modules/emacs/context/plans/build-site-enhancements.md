---
created: "2026-09-16"
last_edited: "2026-09-16"
---

# Build Site — Enhancements

11 tasks across 1 tier from 3 kits (writing R1–R4 / polish R1–R5 / tooling R1–R2): 10 NEW features (pdf-tools, jinx, olivetti, tempel; nerd-icons, helpful, vundo, completion-extras; vterm, workspaces) plus one evil-feature TWEAK (polish R5 — add `org`/`org-agenda` to `evil-collection-mode-list`). Every `deps` points at an already-built prior-site feature (completion, dired, keybinds, evil are Done), so there are NO intra-site blockers — the site is flat, single-tier, fully parallel. GUI-only; no new Emacs packages beyond those named in the kits.

## Tier 0 — No Dependencies (Start Here)

All 11 tasks are independent. Each new feature = `features/<name>.nix` + `emacs/lisp/init-<name>.el` + an import line in `features/default.nix`; keybind/window leaves self-register via compile-safe FUNCTIONS inside `(with-eval-after-load 'init-evil …)` / `(with-eval-after-load 'init-keybinds …)`. `nerd-icons` (deps=`[completion dired]`) and `completion-extras` (deps=`[completion]`) point only at already-built foundation features, so they carry no in-site blocker; `workspaces` extends the already-built `my/window-map`. polish R5 edits the already-built `init-evil.el`.

| Task | Title | Cavekit | Requirement | Effort |
|------|-------|---------|-------------|--------|
| T-001 | pdf-tools feature: `features/pdf-tools.nix` (deps=[], pkg `pdf-tools`, no binary) + `init-pdf-tools.el` (install wired, `.pdf`→`pdf-view-mode` via auto-mode, fit-page defaults) + registry import | writing | R1 | M |
| T-002 | jinx feature: `features/jinx.nix` (deps=[], pkg `jinx`, binaries `enchant`+`hunspellDicts.en_US`) + `init-jinx.el` (hooks on text/org/typst-ts; `SPC t s`→`jinx-mode` self-registered) + registry import | writing | R2 | M |
| T-003 | olivetti feature: `features/olivetti.nix` (deps=[], pkg `olivetti`) + `init-olivetti.el` (`olivetti-body-width`≈100; `SPC t z`→`olivetti-mode` self-registered) + registry import | writing | R3 | S |
| T-004 | tempel feature: `features/tempel.nix` (deps=[], pkgs `tempel`+`tempel-collection`) + `init-tempel.el` (`tempel-complete` on `completion-at-point-functions`; `tempel-path`→`templates.eld` under config root) + registry import | writing | R4 | M |
| T-005 | nerd-icons feature: `features/nerd-icons.nix` (deps=[completion dired], pkgs `nerd-icons`+`-completion`+`-corfu`, binary `nerd-fonts.symbols-only`) + `init-nerd-icons.el` (completion-mode; corfu-margin-formatter; dirvish icons; all load-safe) + registry import | polish | R1 | M |
| T-006 | helpful feature: `features/helpful.nix` (deps=[], pkg `helpful`) + `init-helpful.el` (four `[remap describe-*]` global binds; NO leader registration) + registry import | polish | R2 | S |
| T-007 | vundo feature: `features/vundo.nix` (deps=[], pkg `vundo` only, no undo-tree) + `init-vundo.el` (`SPC u`→`vundo` self-registered) + registry import | polish | R3 | S |
| T-008 | completion-extras feature: `features/completion-extras.nix` (deps=[completion], pkgs `embark-consult`+`wgrep`) + `init-completion-extras.el` (embark-consult after embark+consult; wgrep available) + registry import | polish | R4 | S |
| T-009 | evil TWEAK (polish R5): add `org` and `org-agenda` to `evil-collection-mode-list` in existing `init-evil.el` — no new feature file, no new package | polish | R5 | S |
| T-010 | vterm feature: `features/vterm.nix` (deps=[], pkg `vterm`, no binary — C module built by Nix) + `init-vterm.el` (`vterm-shell`→fish; `SPC '`→`vterm` self-registered) + registry import | tooling | R1 | M |
| T-011 | workspaces feature: `features/workspaces.nix` (deps=[], pkg `tabspaces`) + `init-workspaces.el` (`tab-bar-mode`+`tabspaces-mode`; `S`/`K`/`r` on `my/window-map` via `define-key` inside `with-eval-after-load 'init-keybinds`) + registry import | tooling | R2 | M |

## Summary

| Tier | Tasks | Effort breakdown |
|------|-------|------------------|
| 0 | 11 | M×6 (T-001, T-002, T-004, T-005, T-010, T-011), S×5 (T-003, T-006, T-007, T-008, T-009) |

**Total: 11 tasks, 1 tier** (M×6, S×5). Depth for all tasks: `standard` (all three kits complexity = medium).

### Cross-cutting constraints (apply to every task)
- **F-001 compile-safe rule:** leader leaves register via the FUNCTION `my/leader-set` (never the `my/leader-def` macro); window-prefix leaves use plain `define-key` on the `my/window-map` defvar. All registrations wrap in `(with-eval-after-load 'init-evil …)` (leader) / `(with-eval-after-load 'init-keybinds …)` (window map) so each module loads cleanly when the owning feature is disabled. A macro call would native/byte-compile to a bare call and hit `invalid-function` at runtime.
- **GUI-only:** Emacs 30.2, GUI frame only. No terminal-mode fallbacks.
- **No new packages:** only the packages named in the kits; no additions.
- **Registry parity:** every new feature adds exactly one import line to `features/default.nix`; `<name>` matches the `.nix` file and `init-<name>.el`. Each `init-<name>.el` ends in `(provide 'init-<name>)`.

### Validation (sandbox-checkable vs deferred)
- **Sandbox:** `nix` parse of every new `features/*.nix`; resolver toposort with new deps (`nerd-icons`=[completion,dired], `completion-extras`=[completion]) resolving against already-enabled features; all modules lint clean; `init-<name>` batch-loads where it uses only built-ins; grep confirms leader leaves use the `my/leader-set` FUNCTION inside `(with-eval-after-load 'init-evil …)`, workspaces uses `define-key` on `my/window-map` inside `(with-eval-after-load 'init-keybinds …)`, helpful installs the four `[remap describe-*]` binds with no leader registration, vundo closure has no `undo-tree`, `evil-collection-mode-list` contains `org` and `org-agenda`.
- **Deferred to `home-manager switch` + GUI (COVERED-with-deferral, NOT gaps):** `epdfinfo`/real PDF render in `pdf-view-mode` (T-001); enchant en_US dictionary discovery + `enchant`/`enchant-2` on PATH (T-002); olivetti centering in a real frame (T-003); tempel candidates surfacing through corfu (T-004); Nerd Font glyph rendering in marginalia/corfu/dirvish — font-linked via `home.packages` into `~/Library/Fonts/HomeManager` on darwin, not PATH (T-005); helpful buffers opening from `SPC h f/v/k` (T-006); vundo tree UI (T-007); embark-export→wgrep round-trip (T-008); Evil agenda navigation (T-009); vterm C-module producing a working `fish` terminal + live `SPC '` (T-010); tabspaces switch/create/close with per-tab buffer isolation + the `completing-read` picker's arrow-nav/type-to-filter through vertico/orderless (T-011).

## Coverage Matrix

Every acceptance criterion from writing R1–R4, polish R1–R5, tooling R1–R2. Deferred-verify criteria are marked COVERED (the task carries the criterion with a deferral note); they are not gaps.

| Cavekit | Req | Criterion (abbreviated) | Task(s) | Status |
|---------|-----|-------------------------|---------|--------|
| writing | R1 | `pdf-tools.nix` shape (enable, deps=[], pkg pdf-tools) + added to imports | T-001 | COVERED |
| writing | R1 | `init-pdf-tools` loads clean + `(provide 'init-pdf-tools)` | T-001 | COVERED |
| writing | R1 | Installation wired (`pdf-tools-install`/`pdf-loader-install`) | T-001 | COVERED |
| writing | R1 | `.pdf` auto-selects `pdf-view-mode` via auto/magic-mode-alist (no key) | T-001 | COVERED |
| writing | R1 | Sane display defaults applied (fit-page behavior) | T-001 | COVERED |
| writing | R1 | Declares NO binary (`epdfinfo` ships with Nix pkg) | T-001 | COVERED |
| writing | R1 | `deps` = `[ ]` | T-001 | COVERED |
| writing | R2 | `jinx.nix` shape (pkg jinx; binaries enchant + hunspellDicts.en_US) + imports | T-002 | COVERED |
| writing | R2 | `init-jinx` loads clean + `(provide 'init-jinx)` | T-002 | COVERED |
| writing | R2 | `jinx-mode` via hooks on text-mode/org-mode/typst-ts-mode | T-002 | COVERED |
| writing | R2 | `SPC t s`→`jinx-mode` via `my/leader-set` inside `with-eval-after-load 'init-evil` (compile-safe) | T-002 | COVERED |
| writing | R2 | `jinx-correct` stays on default `M-$` (not rebound) | T-002 | COVERED |
| writing | R2 | Declares enchant + en_US dict binaries; on PATH + dict discoverable after activation | T-002 | COVERED |
| writing | R2 | `deps` = `[ ]` | T-002 | COVERED |
| writing | R3 | `olivetti.nix` shape (pkg olivetti) + imports | T-003 | COVERED |
| writing | R3 | `init-olivetti` loads clean + `(provide 'init-olivetti)` | T-003 | COVERED |
| writing | R3 | `olivetti-body-width` set to centered fixed column (~100) | T-003 | COVERED |
| writing | R3 | `SPC t z`→`olivetti-mode` via `my/leader-set` inside `with-eval-after-load 'init-evil` (compile-safe) | T-003 | COVERED |
| writing | R3 | `deps` = `[ ]` | T-003 | COVERED |
| writing | R4 | `tempel.nix` shape (pkgs tempel + tempel-collection) + imports | T-004 | COVERED |
| writing | R4 | `init-tempel` loads clean + `(provide 'init-tempel)` | T-004 | COVERED |
| writing | R4 | `tempel-complete` added to `completion-at-point-functions` | T-004 | COVERED |
| writing | R4 | Template insertion/expansion available (`tempel-expand`/`tempel-insert`) | T-004 | COVERED |
| writing | R4 | `tempel-path` set to `templates.eld` under config root (no missing-file error) | T-004 | COVERED |
| writing | R4 | `deps` = `[ ]` | T-004 | COVERED |
| polish | R1 | `nerd-icons.nix` shape (deps=[completion dired]; 3 pkgs; binary nerd-fonts.symbols-only) + imports | T-005 | COVERED |
| polish | R1 | `init-nerd-icons` loads clean + `(provide 'init-nerd-icons)` | T-005 | COVERED |
| polish | R1 | `nerd-icons-completion-mode` active (marginalia annotations) | T-005 | COVERED |
| polish | R1 | `nerd-icons-corfu-formatter` added to `corfu-margin-formatters` | T-005 | COVERED |
| polish | R1 | `dirvish` uses `nerd-icons` for file icons (not all-the-icons) | T-005 | COVERED |
| polish | R1 | corfu/marginalia/dirvish integrations wired load-safe (`with-eval-after-load`) — no void-var | T-005 | COVERED |
| polish | R1 | Declares Nerd Font binary (`nerd-fonts.symbols-only`) | T-005 | COVERED |
| polish | R1 | `deps` = `[ "completion" "dired" ]` | T-005 | COVERED |
| polish | R2 | `helpful.nix` shape (pkg helpful) + imports | T-006 | COVERED |
| polish | R2 | `init-helpful` loads clean + `(provide 'init-helpful)` | T-006 | COVERED |
| polish | R2 | Four `[remap describe-*]`→`helpful-*` global binds installed | T-006 | COVERED |
| polish | R2 | `SPC h f/v/k` resolve to helpful via remap WITHOUT rebinding (no leader reg) | T-006 | COVERED |
| polish | R2 | `deps` = `[ ]` | T-006 | COVERED |
| polish | R3 | `vundo.nix` shape (pkg vundo) + imports | T-007 | COVERED |
| polish | R3 | `init-vundo` loads clean + `(provide 'init-vundo)` | T-007 | COVERED |
| polish | R3 | Closure adds `vundo` only — no `undo-tree` | T-007 | COVERED |
| polish | R3 | `SPC u`→`vundo` via `my/leader-set` inside `with-eval-after-load 'init-evil` (compile-safe) | T-007 | COVERED |
| polish | R3 | `deps` = `[ ]` | T-007 | COVERED |
| polish | R4 | `completion-extras.nix` shape (deps=[completion]; pkgs embark-consult + wgrep) + imports | T-008 | COVERED |
| polish | R4 | `init-completion-extras` loads clean + `(provide 'init-completion-extras)` | T-008 | COVERED |
| polish | R4 | `embark-consult` wired to load after both embark and consult | T-008 | COVERED |
| polish | R4 | `wgrep` available (exported grep made editable, `C-c C-p`) | T-008 | COVERED |
| polish | R4 | `deps` = `[ "completion" ]` (strict) | T-008 | COVERED |
| polish | R5 | `evil-collection-mode-list` includes `org` and `org-agenda` | T-009 | COVERED |
| polish | R5 | No new feature file / no new package (edits existing evil feature only) | T-009 | COVERED |
| polish | R5 | Agenda navigation under Evil works (deferred verify) | T-009 | COVERED |
| tooling | R1 | `vterm.nix` shape (pkg vterm) + imports | T-010 | COVERED |
| tooling | R1 | `init-vterm` loads clean + `(provide 'init-vterm)` | T-010 | COVERED |
| tooling | R1 | Declares NO runtime binary (C module built by Nix) | T-010 | COVERED |
| tooling | R1 | `vterm-shell` set to user's `fish` shell | T-010 | COVERED |
| tooling | R1 | `SPC '`→`vterm` via `my/leader-set` inside `with-eval-after-load 'init-evil` (compile-safe) | T-010 | COVERED |
| tooling | R1 | `deps` = `[ ]` | T-010 | COVERED |
| tooling | R2 | `workspaces.nix` shape (pkg tabspaces) + imports | T-011 | COVERED |
| tooling | R2 | `init-workspaces` loads clean + `(provide 'init-workspaces)` | T-011 | COVERED |
| tooling | R2 | `tab-bar-mode` + `tabspaces-mode` active (per-project buffer isolation) | T-011 | COVERED |
| tooling | R2 | `S`/`K`/`r` on `my/window-map` via `define-key` inside `with-eval-after-load 'init-keybinds` | T-011 | COVERED |
| tooling | R2 | `C-SPC S` reads name via `completing-read` through vertico/orderless (switch/create) | T-011 | COVERED |
| tooling | R2 | `define-key` guarded so module loads cleanly when `keybinds` disabled | T-011 | COVERED |
| tooling | R2 | `deps` = `[ ]` | T-011 | COVERED |

**Coverage: 64/64 criteria (100%)**

## Dependency Graph

Flat, single-tier site: no intra-site dependencies (all `deps` point at already-built prior-site features). Every node is isolated and can run in parallel.

```mermaid
graph LR
    T-001[T-001 pdf-tools]
    T-002[T-002 jinx]
    T-003[T-003 olivetti]
    T-004[T-004 tempel]
    T-005[T-005 nerd-icons]
    T-006[T-006 helpful]
    T-007[T-007 vundo]
    T-008[T-008 completion-extras]
    T-009[T-009 evil org/agenda tweak]
    T-010[T-010 vterm]
    T-011[T-011 workspaces]
```
