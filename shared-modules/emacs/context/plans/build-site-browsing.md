---
created: "2026-09-16"
last_edited: "2026-09-25"
---

# Build Site — Browsing (eww-only)

3 tasks, 1 tier, from cavekit-browsing.md (R1–R5) + amendments to cavekit-notetaking.md (R1, web templates) and cavekit-foundation.md (R3, evil eww). One new `browsing` feature (eww + link-hint + capture-from-page) plus an org-template tweak and an evil-collection tweak. GUI-only, eww-only (no xwidget/adblock).

## Tier 0 — No Dependencies (Start Here)

| Task | Title | Cavekit | Requirement | Effort |
|------|-------|---------|-------------|--------|
| T-001 | browsing feature: `features/browsing.nix` (deps=[], pkg `link-hint`) + `init-browsing.el` (`browse-url-browser-function`=`eww-browse-url`; `eww-search-prefix`=Kagi; `SPC "`→`eww` same-window via `my/leader-set`; readable defaults; `link-hint-open-link` bound in eww; capture-from-page command + eww key storing page/selection → org "web" template; which-key label) + registry import | browsing | R1, R2, R4, R5 | M |
| T-002 | org web capture templates: add "web link" + "web quote" templates (link + selected region) to `init-org.el`'s `org-capture-templates`; ensure `ol-eww`/`org-eww` loaded so eww pages store a URL+title link | browsing / notetaking | R4 / R1 | S |
| T-003 | evil tweak: add `eww` to `evil-collection-mode-list` in `init-evil.el` (no new feature/package) | browsing / foundation | R3 | S |

## Summary

| Tier | Tasks | Effort breakdown |
|------|-------|------------------|
| 0 | 3 | M×1 (T-001), S×2 (T-002, T-003) |

**Total: 3 tasks, 1 tier.** Depth: `standard` (T-001, T-002), `quick` (T-003).

### Cross-cutting constraints
- **eww-only:** no xwidget/WebKit, no adblock machinery. `browsing` declares only `link-hint`; everything else is built-in (eww, ol-eww, browse-url).
- **F-001 compile-safe:** leader leaf (`SPC "`) via the `my/leader-set` FUNCTION inside `(with-eval-after-load 'init-evil ...)`; in-buffer eww keys via the `general-define-key` macro (state-aware, `:keymaps 'eww-mode-map`) — the same autoloaded macro `my/leader-set` wraps, so it is F-001-safe (F-002 reconciliation: impl uses `general-define-key`, not raw `define-key`, so visual-state `c` on a region drives the quote path and the binding integrates with evil-collection-eww).
- **Soft link:** T-001's capture command fires `org-capture` into the web template T-002 defines (both land this cycle; separate files → no hard blocker). T-003 is an independent one-line edit.

### Validation (sandbox vs deferred)
- **Sandbox:** `features/browsing.nix` parses + resolver toposort accepts it (`link-hint` in closure); modules lint clean; `init-browsing`/`init-org` load where built-ins allow; grep confirms `browse-url-browser-function`=`eww-browse-url`, `eww-search-prefix`=Kagi, `SPC "`→eww, `link-hint-open-link` in eww-mode-map, the capture command + `ol-eww`, the org web templates, and `eww` in `evil-collection-mode-list`.
- **Deferred to `home-manager switch` + GUI:** eww opening on `SPC "`, **Kagi rendering/login in eww** (verify-at-runtime — swap search URL if poor), link-hint following, Evil keys in eww, and the capture-from-page flow. Out-of-store symlink → live on Emacs restart (once `browsing` is registered).

## Coverage Matrix

| Cavekit | Req | Criterion (abbreviated) | Task(s) | Status |
|---------|-----|-------------------------|---------|--------|
| browsing | R1 | `browsing.nix` shape (deps=[], pkg link-hint) + import | T-001 | COVERED |
| browsing | R1 | `init-browsing` loads + `(provide 'init-browsing)` | T-001 | COVERED |
| browsing | R1 | `browse-url-browser-function` = `eww-browse-url` | T-001 | COVERED |
| browsing | R1 | `eww-search-prefix` = Kagi | T-001 | COVERED |
| browsing | R1 | `SPC "` opens eww in current window (same-window) via my/leader-set | T-001 | COVERED |
| browsing | R1 | sane reading defaults; native nav works | T-001 | COVERED (GUI-deferred) |
| browsing | R1 | `deps = []` | T-001 | COVERED |
| browsing | R2 | closure includes `link-hint` | T-001 | COVERED |
| browsing | R2 | eww key → `link-hint-open-link` (labels + follow) | T-001 | COVERED |
| browsing | R2 | mouse-free link following works | T-001 | COVERED (GUI-deferred) |
| browsing | R3 | `evil-collection-mode-list` includes `eww` | T-003 | COVERED |
| browsing | R3 | eww buffers Evil-navigable | T-003 | COVERED (deferred) |
| browsing | R4 | eww `org-store-link` (`ol-eww`) → URL + title | T-002 | COVERED |
| browsing | R4 | org "web link" + "web quote" (selection) templates | T-002 | COVERED |
| browsing | R4 | eww key stores link + invokes org-capture into web template (page or selection) | T-001 | COVERED |
| browsing | R4 | capture returns to eww (flow uninterrupted; ui-presentation R2) | T-001 | COVERED (deferred) |
| browsing | R5 | `SPC "` + which-key label | T-001 | COVERED |
| browsing | R5 | eww link-hint + capture keys registered by the feature | T-001 | COVERED |
| browsing | R5 | all registrations compile-safe (F-001) | T-001 | COVERED |

**Coverage: 19/19 criteria (100%)**

## Dependency Graph

```mermaid
graph LR
    T-001[T-001 browsing feature]
    T-002[T-002 org web templates]
    T-003[T-003 evil eww tweak]
    T-002 -. web template used by capture .-> T-001
```
