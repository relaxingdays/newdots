---
created: "2026-09-16"
last_edited: "2026-09-16"
---

# Build Site — UI Presentation

1 task, 1 tier, from cavekit-ui-presentation.md (R1–R6): one new `ui-popups`
feature — a single `emacs/lisp/init-ui-popups.el` of `display-buffer-alist` rules
(+ one `with-eval-after-load 'magit` tweak) plus `features/ui-popups.nix` (zero
packages) and its registry import. No intra-site dependencies; every buffer it
routes belongs to already-built features. GUI-only.

## Tier 0 — No Dependencies (Start Here)

| Task | Title | Cavekit | Requirement | Effort |
|------|-------|---------|-------------|--------|
| T-001 | ui-popups feature: `features/ui-popups.nix` (enable, deps=[], no pkg/binary) + `init-ui-popups.el` (all `display-buffer-alist` rules: capture→child-frame, help→right side window, vterm→same-window, compilation/messages/warnings/embark/grep/xref→bottom ~0.3; + `magit-display-buffer-fullframe-status-v1` via `with-eval-after-load 'magit`) + registry import | ui-presentation | R1–R6 | M |

## Summary

| Tier | Tasks | Effort breakdown |
|------|-------|------------------|
| 0 | 1 | M×1 |

**Total: 1 task, 1 tier.** Depth: `standard` (kit complexity = medium).

### Cross-cutting constraints
- **GUI-only:** child-frame (capture) and side/bottom windows apply in a GUI frame; TTY degrades to normal windows without error.
- **No new packages:** `features/ui-popups.nix` declares `packages = epkgs: [ ]` and no `binaries`; everything is built-in (`display-buffer-alist`, `display-buffer-in-child-frame`, `display-buffer-in-side-window`, `display-buffer-same-window`, `display-buffer-at-bottom`, and magit's own full-frame function).
- **Routes only:** this feature owns no commands or keybinds — it only places buffers produced by org/magit/vterm/embark/help. The magit + vterm tweaks are guarded by `with-eval-after-load` so they no-op when those features are disabled.

### Validation (sandbox vs deferred)
- **Sandbox:** `features/ui-popups.nix` parses; resolver toposort accepts `deps=[]`; `init-ui-popups` batch-loads clean and `(provide 'init-ui-popups)`s (it only mutates `display-buffer-alist` + sets `magit-display-buffer-function` inside `with-eval-after-load` — all built-in symbols); grep confirms the alist entries (capture child-frame, help side-window, vterm same-window, bottom-popup entries) and the magit full-frame assignment exist; module lints clean.
- **Deferred to `home-manager switch` + GUI:** centered child-frame for capture; right side-window reuse for help; magit filling/restoring the frame; vterm taking over the current window; bottom-popup docking + no-focus-steal. (Out-of-store symlink → live on Emacs restart once the feature is registered.)

## Coverage Matrix

| Cavekit | Req | Criterion (abbreviated) | Task(s) | Status |
|---------|-----|-------------------------|---------|--------|
| ui-presentation | R1 | `ui-popups.nix` shape (enable, deps=[], packages=[], no binary) + registry import | T-001 | COVERED |
| ui-presentation | R1 | `init-ui-popups` loads clean + `(provide 'init-ui-popups)` | T-001 | COVERED |
| ui-presentation | R1 | all rules added to built-in `display-buffer-alist` (no popper/package) | T-001 | COVERED |
| ui-presentation | R1 | GUI-only; child-frame degrades to normal window on TTY | T-001 | COVERED |
| ui-presentation | R1 | `deps = [ ]` | T-001 | COVERED |
| ui-presentation | R2 | alist entry for `\`CAPTURE-` + `*Org Select*` → `display-buffer-in-child-frame`, centered params | T-001 | COVERED |
| ui-presentation | R2 | `SPC o c` shows capture in centered child-frame (GUI), no split | T-001 | COVERED (GUI-deferred) |
| ui-presentation | R2 | TTY fallback to normal window, no error | T-001 | COVERED (deferred) |
| ui-presentation | R3 | `*Help*`/`help-mode`/`helpful-mode` → right side window, width ~80 | T-001 | COVERED |
| ui-presentation | R3 | `slot`/reuse so repeated help reuses the same panel | T-001 | COVERED |
| ui-presentation | R3 | `SPC h f/v/k` doc buffer in right side window, source not replaced | T-001 | COVERED (GUI-deferred) |
| ui-presentation | R4 | `magit-display-buffer-function` = fullframe-status-v1, in `with-eval-after-load 'magit` | T-001 | COVERED |
| ui-presentation | R4 | `SPC g g` fills frame; `q` restores layout | T-001 | COVERED (deferred) |
| ui-presentation | R5 | alist entry `*vterm*` → same-window display | T-001 | COVERED |
| ui-presentation | R5 | `SPC '` replaces current window with vterm (no split/pop) | T-001 | COVERED (deferred) |
| ui-presentation | R6 | alist entries for compilation/messages/warnings/embark/grep/xref → bottom, height ~0.3 | T-001 | COVERED |
| ui-presentation | R6 | bottom popups don't steal focus (non-interactive); interactive may select | T-001 | COVERED (deferred) |
| ui-presentation | R6 | dismissable with `q` (major modes' own binding; not rebound) | T-001 | COVERED |

**Coverage: 18/18 criteria (100%)**

## Dependency Graph

```mermaid
graph LR
    T-001[T-001 ui-popups feature: display-buffer rules]
```
