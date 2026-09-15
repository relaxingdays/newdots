---
created: "2026-09-15"
last_edited: "2026-09-15"
---

# Build Site — Keybinds

11 tasks across 3 tiers from cavekit-keybinds.md (R1–R6): one new `keybinds` feature (leader taxonomy + which-key group labels, `C-SPC` window prefix + `C-hjkl` nav + help→F1, built-in global groups) plus evil-infra extension (`my/localleader-def`/`my/localleader-set`, relocating `SPC w`/`SPC q` out of evil) and per-feature self-registration edits (completion, magit, eglot, org, org-roam, lang-typst, lang-elisp). GUI-only; no new packages or binaries.

## Tier 0 — No Dependencies (Start Here)

The evil-infra root. Almost everything depends on it: the localleader consumers need `my/localleader-set`, and the `keybinds` feature must not double-bind `SPC w` (evil must release it first).

| Task | Title | Cavekit | Requirement | Effort |
|------|-------|---------|-------------|--------|
| T-001 | evil-infra: add `my/localleader-def` + compile-safe `my/localleader-set` FUNCTION; REMOVE global `SPC w`/`SPC q` leaf binds | keybinds | R3, R6 | M |

## Tier 1 — Depends on Tier 0

The `keybinds` feature scaffold (which registers group labels + rebinds `SPC w`) and the localleader consumers (which call `my/localleader-set`). All hard-blocked on T-001.

| Task | Title | Cavekit | Requirement | blockedBy | Effort |
|------|-------|---------|-------------|-----------|--------|
| T-002 | keybinds feature scaffold + R1 leader taxonomy: which-key group labels + top-level leaves (`SPC SPC`, `SPC w`) | keybinds | R1 | T-001 | M |
| T-005 | org: `+org` leader leaves (`oa/oc/ol`) + full org `,` localleader set (incl. `+insert`/`+clock` labels) | keybinds | R3, R5 | T-001 | M |
| T-006 | lang-typst: MOVE `typst-preview-mode` off global `SPC p` onto `,p`, add `,c` compile; stop binding global `SPC p` | keybinds | R3, R5, R6 | T-001 | S |
| T-007 | lang-elisp: elisp `,` localleader set (`,e`/`,b`/`,r`) | keybinds | R3, R5 | T-001 | S |

## Tier 2 — Depends on Tier 1

Sub-features built into `init-keybinds.el` (window mgmt, built-in groups) hard-blocked on the T-002 scaffold, plus leader-only leaf tasks. The leader-only tasks (T-008/T-009/T-010/T-011) use the pre-existing `my/leader-set` and have no hard infra dep; the edge to T-002 is a soft ordering so which-key shows the `+group` labels once their leaves land.

| Task | Title | Cavekit | Requirement | blockedBy | Effort |
|------|-------|---------|-------------|-----------|--------|
| T-003 | keybinds R2: `C-SPC` window prefix (`h/j/k/l/d/z/=/o`) + `C-hjkl` windmove (global) + help→`<F1>` | keybinds | R2, R6 | T-002 | M |
| T-004 | keybinds R4: built-in global groups — `+file/find` ops, `+buffer`, `+project`, `+help`, `+toggle`, `+quit` | keybinds | R4, R6 | T-002 | M |
| T-008 | completion: add `fr` `consult-recent-file`, `fl` `consult-line`, `bb` `consult-buffer` (existing `ff/fg/fb/ft` kept) | keybinds | R5, R6 | T-002 (soft) | S |
| T-009 | magit: CHANGE `SPC g`→`SPC g g` (`gg` `magit-status`) + add `gb` `magit-blame`, `gl` `magit-log-current` | keybinds | R5, R6 | T-002 (soft) | S |
| T-010 | eglot: NEW `+code` leaves `ca/cr/cd/cR/cf/ce` | keybinds | R5 | T-002 (soft) | M |
| T-011 | org-roam: NEW `+notes` leaves `nf/ni/nc/nt/nb` | keybinds | R5 | T-002 (soft) | S |

## Summary

| Tier | Tasks | Effort breakdown |
|------|-------|------------------|
| 0 | 1 | M×1 |
| 1 | 4 | M×2 (T-002, T-005), S×2 (T-006, T-007) |
| 2 | 6 | M×3 (T-003, T-004, T-010), S×3 (T-008, T-009, T-011) |

**Total: 11 tasks, 3 tiers** (M×6, S×5). Depth for all tasks: `standard` (kit complexity = medium).

### Cross-cutting constraints (apply to every registration task)
- **F-001 compile-safe rule:** register leaves via the compile-safe FUNCTION (`my/leader-set` / `my/localleader-set`), NEVER the definer macro (`my/leader-def` / `my/localleader-def`). Wrap in `(with-eval-after-load 'init-evil ...)` so modules load cleanly when `evil` is disabled.
- **GUI-only:** no tmux-navigator package, no external module dependency; `windmove`/`project.el` are built-in. `features/keybinds.nix` declares `packages = epkgs: [ ]` and no `binaries`.
- **Deferred verification:** live per-state keybinding resolution, which-key label display, `windmove`/`C-SPC` splits+focus, and help→`<F1>` require `home-manager switch` + a GUI frame. Tasks documenting such criteria mark them COVERED (deferral noted), not gaps. Sandbox verifies: elisp lint clean, forms/defuns exist (grep), function-not-macro usage inside `with-eval-after-load`, evil no longer binds `SPC w`/`SPC q`, lang-typst no longer binds global `SPC p`, magit binds `gg` not `g`, `keybinds.nix` in registry + resolver eval clean.

## Coverage Matrix

| Cavekit | Req | Criterion (abbreviated) | Task(s) | Status |
|---------|-----|-------------------------|---------|--------|
| keybinds | R1 | `keybinds` feature exists (`features/keybinds.nix` + `default.nix` import; `init-keybinds` loads + `(provide 'init-keybinds)`) | T-002 | COVERED |
| keybinds | R1 | `SPC SPC` → `execute-extended-command` in normal/visual/motion | T-002 | COVERED |
| keybinds | R1 | `SPC w` → `save-buffer` (kept, relocated from evil) | T-002 | COVERED |
| keybinds | R1 | which-key group labels `f/b/p/g/c/o/n/h/t/q` | T-002 | COVERED |
| keybinds | R1 | group labels registered by `keybinds` (not leaf-owning features) | T-002 | COVERED |
| keybinds | R1 | label + top-level-leaf registration via `my/leader-set` FUNCTION inside `with-eval-after-load` (F-001) | T-002 | COVERED |
| keybinds | R2 | `C-SPC` is a global prefix (any Evil state) | T-003 | COVERED |
| keybinds | R2 | `C-SPC` leaves: `h/j/k/l` splits (focus follows), `d` close, `z` zoom toggle, `=` balance-windows, `o` other-window | T-003 | COVERED |
| keybinds | R2 | `C-h/C-j/C-k/C-l` → windmove (global, any state) | T-003 | COVERED |
| keybinds | R2 | help relocated to `<F1>`; help not lost (`<F1>` + `SPC h` both reach help) | T-003 | COVERED |
| keybinds | R2 | GUI-only: no tmux-navigator/external dep; built-in `windmove` used directly | T-003 | COVERED |
| keybinds | R2 | `C-SPC`/`C-hjkl`/`help-char` = unconditional global-map wiring (not leader-gated) | T-003 | COVERED |
| keybinds | R3 | evil defines `my/localleader-def` via `general-create-definer`, prefix `,`, states normal/visual | T-001 | COVERED |
| keybinds | R3 | evil defines `my/localleader-set` as a FUNCTION (`defun`), compile-safe, mirroring `my/leader-set` | T-001 | COVERED |
| keybinds | R3 | feature modules register localleader inside `(with-eval-after-load 'init-evil ...)` | T-005, T-006, T-007 | COVERED |
| keybinds | R3 | org localleader binds present in `org-mode` (full `,` table) | T-005 | COVERED |
| keybinds | R3 | typst localleader `,p` and `,c` in `typst-ts-mode` | T-006 | COVERED |
| keybinds | R3 | elisp localleader `,e`/`,b`/`,r` in `emacs-lisp-mode` | T-007 | COVERED |
| keybinds | R3 | which-key sub-group labels `,i`=`+insert`, `,c`=`+clock` in `org-mode` | T-005 | COVERED |
| keybinds | R4 | `+file/find` ops `fR`/`fD`/`fS`/`fy` bound in normal/visual/motion | T-004 | COVERED |
| keybinds | R4 | `+buffer` built-ins `bd`/`br`/`bn`/`bp`/`bi`/`bs` | T-004 | COVERED |
| keybinds | R4 | `+project` `pp`/`pf`/`pb`/`pd`/`pc` (project.el built-in) | T-004 | COVERED |
| keybinds | R4 | `+help` `hf`/`hv`/`hk`/`hm`/`ho`/`hi` | T-004 | COVERED |
| keybinds | R4 | `+toggle` `tl`/`tw`/`tt`/`tT` (`tT`=`consult-theme` if consult present, else `load-theme`) | T-004 | COVERED |
| keybinds | R4 | `+quit` `qq`/`qQ`/`qf`/`qr` | T-004 | COVERED |
| keybinds | R4 | all leaves via `my/leader-set` FUNCTION inside `with-eval-after-load` (F-001) | T-004 | COVERED |
| keybinds | R5 | completion: `ff/fg/fb/ft` kept + `fr`/`fl` + `bb` | T-008 | COVERED |
| keybinds | R5 | magit: `gg`/`gb`/`gl` (CHANGE `SPC g`→`SPC g g`) | T-009 | COVERED |
| keybinds | R5 | eglot: NEW `ca`/`cr`/`cd`/`cR`/`cf`/`ce` | T-010 | COVERED |
| keybinds | R5 | org: NEW `oa`/`oc`/`ol` + org `,` set (R3) | T-005 | COVERED |
| keybinds | R5 | org-roam: NEW `nf`/`ni`/`nc`/`nt`/`nb` | T-011 | COVERED |
| keybinds | R5 | lang-typst: typst `,` set + MOVE preview off global `SPC p` (no global `SPC p`) | T-006 | COVERED |
| keybinds | R5 | lang-elisp: elisp `,` set `,e`/`,b`/`,r` | T-007 | COVERED |
| keybinds | R5 | dired UNCHANGED: `SPC d`→`dirvish` | none (existing `init-dired.el`) | COVERED |
| keybinds | R5 | every registration via compile-safe FUNCTION inside `with-eval-after-load`; loads clean w/o evil (F-001) | T-005, T-006, T-007, T-008, T-009, T-010, T-011 | COVERED |
| keybinds | R6 | KEPT: `;`↔`:` swap (owned by evil, unchanged) | T-001 (preserved), existing `init-evil.el` | COVERED |
| keybinds | R6 | KEPT: Telescope cluster `SPC ff/fg/fb/ft`, unchanged meaning | T-008 (preserved), existing `init-completion.el` | COVERED |
| keybinds | R6 | KEPT: `SPC w`→`save-buffer`, relocated to `keybinds` | T-002 | COVERED |
| keybinds | R6 | CHANGE: `SPC q` becomes `+quit` group; evil's global `SPC q`→`evil-quit` REMOVED | T-001 (removal), T-004 (group) | COVERED |
| keybinds | R6 | CHANGE: `SPC g` becomes `+git` group with `magit-status` at `SPC g g` | T-009 | COVERED |
| keybinds | R6 | CHANGE: `typst-preview-mode` moves off global `SPC p` onto `,p`; `SPC p` becomes `+project` | T-006 (move), T-004 (project group) | COVERED |
| keybinds | R6 | OVERRIDE documented: `C-SPC` was `set-mark-command` → window prefix | T-003 | COVERED |
| keybinds | R6 | OVERRIDE documented: `C-h` was help → `windmove-left`; help→`<F1>` | T-003 | COVERED |
| keybinds | R6 | infra (`my/leader-def/set`, `my/localleader-def/set`) + `;`/`:` stay in evil; only `SPC w`/`SPC q` leaves relocate | T-001 | COVERED |

**Coverage: 44/44 criteria (100%)**

## Dependency Graph

```mermaid
graph LR
    T-001 --> T-002
    T-001 --> T-005
    T-001 --> T-006
    T-001 --> T-007
    T-002 --> T-003
    T-002 --> T-004
    T-002 --> T-008
    T-002 --> T-009
    T-002 --> T-010
    T-002 --> T-011
```

Arrows point dependency → dependent. Within a tier, tasks with no edge between them run in parallel: T-002/T-005/T-006/T-007 (Tier 1) are parallel once T-001 lands; T-003/T-004/T-008/T-009/T-010/T-011 (Tier 2) are parallel once T-002 lands. Soft edges (T-002→T-008/T-009/T-010/T-011) enforce which-key `+group` label ordering, not a code dependency.
