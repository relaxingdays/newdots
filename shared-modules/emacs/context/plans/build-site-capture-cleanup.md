---
created: "2026-09-16"
last_edited: "2026-09-16"
---

# Build Site — org-capture pane cleanup

1 task, 1 tier, from cavekit-ui-presentation.md R2 (added criterion). A tweak to the
already-built `ui-popups` feature: tear down the capture child-frame when org-capture
finalizes, so no leftover floating pane is left behind. GUI-only.

## Tier 0 — No Dependencies (Start Here)

| Task | Title | Cavekit | Requirement | Effort |
|------|-------|---------|-------------|--------|
| T-001 | ui-popups: delete the capture child-frame on `org-capture-after-finalize-hook` — record the child-frame when `org-capture-mode` starts, delete it (if live + a child frame) on finalize/abort; parent layout untouched | ui-presentation | R2 | S |

## Summary

| Tier | Tasks | Effort breakdown |
|------|-------|------------------|
| 0 | 1 | S×1 |

**Total: 1 task, 1 tier.** Depth: `quick`.

### Constraints
- Only touches the capture cleanup — the existing display rules (capture float params, help side-split, bottom results, vterm same-window, magit full-frame) are unchanged.
- Delete only a **child frame** (guard on `(frame-parameter … 'parent-frame)` + `frame-live-p`) so the parent frame is never deleted; no-op on TTY.

### Validation (sandbox vs deferred)
- **Sandbox:** `init-ui-popups` lints clean and batch-loads; grep confirms the `org-capture-after-finalize-hook` + `org-capture-mode-hook` wiring and the child-frame guard.
- **Deferred to `home-manager switch` + GUI:** actually capturing (`SPC o c` → `C-c C-c`/`C-c C-k`) and confirming no leftover pane remains. Out-of-store symlink → live on Emacs restart.

## Coverage Matrix

| Cavekit | Req | Criterion (abbreviated) | Task(s) | Status |
|---------|-----|-------------------------|---------|--------|
| ui-presentation | R2 | On finalize/abort the capture child-frame is torn down; no leftover pane; parent layout unchanged | T-001 | COVERED |

**Coverage: 1/1 criteria (100%)**

## Dependency Graph

```mermaid
graph LR
    T-001[T-001 capture child-frame cleanup]
```
