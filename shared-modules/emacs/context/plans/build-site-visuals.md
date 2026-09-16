---
created: "2026-09-16"
last_edited: "2026-09-16"
---

# Build Site — Visuals refinements

5 tasks, 1 tier, from cavekit-visuals.md (R1–R2) + amendments to cavekit-ui-presentation.md (R2), cavekit-notetaking.md (R1), cavekit-tooling.md (R1). Two new features (typography, org-modern) plus three tweaks to already-built features (ui-popups capture pane polish, org-capture idle-preload, vterm `:commands`). All independent — flat, single tier. GUI-only.

## Tier 0 — No Dependencies (Start Here)

| Task | Title | Cavekit | Requirement | Effort |
|------|-------|---------|-------------|--------|
| T-001 | typography feature: `features/typography.nix` (deps=[], no pkg, binary `jetbrains-mono`) + `init-typography.el` (default/fixed-pitch = JetBrains Mono @140, line-spacing 0.1, no ligatures, variable-pitch face) + registry import | visuals | R1 | M |
| T-002 | org-modern feature: `features/org-modern.nix` (deps=[], pkg `org-modern`) + `init-org-modern.el` (org-modern-mode; org-hide-emphasis-markers; scaled headings; variable-pitch-mode in org; org-block/code/verbatim/table/meta-line inherit fixed-pitch) + registry import | visuals | R2 | M |
| T-003 | ui-popups R2 re-polish: capture child-frame → undecorated + `child-frame-border-width` ~2 + `child-frame-border` face mauve + ~80×18 centered (help side-split R3 & bottom results R6 unchanged) | ui-presentation | R2 | S |
| T-004 | org idle-preload: `run-with-idle-timer` → `(require 'org-capture)` shortly after startup (snappy first `SPC o c`; startup stays fast) in `init-org.el` | notetaking | R1 | S |
| T-005 | vterm `:commands` fix: add `:commands (vterm vterm-other-window)` to the vterm use-package so `SPC '` resolves (fixes "vterm is not a command") in `init-vterm.el` | tooling | R1 | S |

## Summary

| Tier | Tasks | Effort breakdown |
|------|-------|------------------|
| 0 | 5 | M×2 (T-001, T-002), S×3 (T-003, T-004, T-005) |

**Total: 5 tasks, 1 tier** (M×2, S×3). Depth: `standard` for T-001/T-002/T-003 (visuals/ui-presentation complexity medium), `quick` for T-004/T-005 (one-line tweaks).

### Cross-cutting constraints
- **GUI-only:** fonts/child-frame/org-modern apply in a GUI frame.
- **Scope:** T-004/T-005 amend already-built features (`org`, `vterm`) with a single added behavior each; T-003 re-polishes the already-built `ui-popups` capture rule. Do NOT change the other ui-popups rules (help side-split, bottom results) — only R2.
- **Font provisioning:** T-001 declares `jetbrains-mono` via the `binaries` field; on darwin it's font-linked into `~/Library/Fonts/HomeManager` (not PATH) — verify-at-switch.
- **Soft link:** org-modern (T-002) enables `variable-pitch-mode` using the `variable-pitch` face that typography (T-001) sets; both are independent files (no hard blocker — the face is set before any org buffer is opened).

### Validation (sandbox vs deferred)
- **Sandbox:** `features/typography.nix` + `features/org-modern.nix` parse; resolver toposort accepts both (`deps=[]`, 29 features) + `jetbrains-mono` in resolved binaries; all touched modules lint clean; `init-typography`/`init-org-modern` batch-load where built-ins allow (face-setting is built-in; org-modern deferred). Grep confirms: default/fixed-pitch=JetBrains Mono@140, line-spacing 0.1, no ligature mode, variable-pitch set (T-001); org-modern-mode + org-hide-emphasis-markers + variable-pitch-mode + fixed-pitch inheritance (T-002); capture child-frame undecorated+border+size (T-003); org idle-timer require (T-004); vterm `:commands` (T-005).
- **Deferred to `home-manager switch` + GUI:** JetBrains Mono rendering, line-spacing/no-ligatures, org-modern prettification + mixed proportional/mono look, the polished floating capture pane, first-capture latency, and `SPC '` resolving live.

## Coverage Matrix

| Cavekit | Req | Criterion (abbreviated) | Task(s) | Status |
|---------|-----|-------------------------|---------|--------|
| visuals | R1 | `typography.nix` shape (deps=[], no pkg, binary jetbrains-mono) + import | T-001 | COVERED |
| visuals | R1 | `init-typography` loads + `(provide 'init-typography)` | T-001 | COVERED |
| visuals | R1 | default + fixed-pitch = JetBrains Mono @~140 | T-001 | COVERED |
| visuals | R1 | line-spacing ≈ 0.1 | T-001 | COVERED |
| visuals | R1 | ligatures NOT enabled | T-001 | COVERED |
| visuals | R1 | variable-pitch face = proportional font | T-001 | COVERED |
| visuals | R1 | declares JetBrains Mono binary (font-linked; renders after switch) | T-001 | COVERED (GUI-deferred) |
| visuals | R1 | `deps = []` | T-001 | COVERED |
| visuals | R2 | `org-modern.nix` shape (deps=[], pkg org-modern) + import | T-002 | COVERED |
| visuals | R2 | `init-org-modern` loads + `(provide 'init-org-modern)` | T-002 | COVERED |
| visuals | R2 | `org-modern-mode` enabled in Org buffers | T-002 | COVERED |
| visuals | R2 | emphasis markers hidden + headings scaled | T-002 | COVERED |
| visuals | R2 | `variable-pitch-mode` in Org (prose proportional) | T-002 | COVERED |
| visuals | R2 | org-block/code/verbatim/table/meta-line inherit fixed-pitch (code/tables mono) | T-002 | COVERED |
| visuals | R2 | `deps = []` | T-002 | COVERED |
| ui-presentation | R2 | capture matched by `\`CAPTURE-` + `*Org Select*` → `display-buffer-in-child-frame` | T-003 | COVERED |
| ui-presentation | R2 | undecorated + ~2px `child-frame-border` mauve | T-003 | COVERED |
| ui-presentation | R2 | ~80×18, centered | T-003 | COVERED |
| ui-presentation | R2 | `SPC o c` shows the floating pane; windows not split/resized | T-003 | COVERED (GUI-deferred) |
| ui-presentation | R2 | TTY fallback to normal window, no error | T-003 | COVERED (deferred) |
| notetaking | R1 | org-capture idle-preloaded (`run-with-idle-timer` → require org-capture); startup stays fast; low first-capture latency | T-004 | COVERED |
| tooling | R1 | `vterm` is a bound autoloaded command via `:commands` (fixes `SPC '` not-a-command) | T-005 | COVERED |

**Coverage: 22/22 criteria (100%)**

## Dependency Graph

```mermaid
graph LR
    T-001[T-001 typography]
    T-002[T-002 org-modern]
    T-003[T-003 ui-popups R2 capture pane]
    T-004[T-004 org idle-preload]
    T-005[T-005 vterm :commands]
```
