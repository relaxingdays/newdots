---
created: "2026-09-16"
last_edited: "2026-09-16"
---

# Implementation — browsing (eww-only)

Build site: context/plans/build-site-browsing.md

## Status: 3/3 tasks DONE

| Task | What | Files |
|------|------|-------|
| T-001 | browsing feature: eww-only browser. `browse-url-browser-function`=`eww-browse-url`, `eww-search-prefix`=Kagi, reading defaults (auto-rename/title, shr img 0.7, wrap). `SPC "` → `my/eww-here` same-window (display-buffer-overriding-action). link-hint `:commands`. eww-map keys via general: `f`→link-hint-open-link, `c`→`my/eww-capture` (org-store-link + org-capture wl/wq). Registered in features/default.nix (30 feats). | features/browsing.nix, emacs/lisp/init-browsing.el, features/default.nix |
| T-002 | org web templates: `wl` "Web link" (`%a` link) + `wq` "Web quote" (`%i` region quote + `%a`) under `("w" "Web")`; `(require 'ol-eww nil t)` in org `:config` for eww store-link (URL+title). | emacs/lisp/init-org.el |
| T-003 | evil: `eww` added to `evil-collection-mode-list` (lazy per-mode wiring unchanged). | emacs/lisp/init-evil.el |

Registry: 1 feature added (browsing, pkg link-hint) → 30 total.

## Validation (sandbox)
- nix parse OK (browsing.nix, default.nix); resolver check passed; `browsing` in dep-ordered enabled list + enabled; `browsing.packages` → `link-hint`.
- check-load.sh: all feature modules lint clean incl. `init-browsing` (parens/lexical-binding/provide).
- F-001: `SPC "` via `my/leader-set` FUNCTION; eww-map keys via `general-define-key` (autoloads at compile — same macro `my/leader-set` wraps). No runtime `*-def` macros.

## Deferred to `home-manager switch` + GUI (out-of-store symlink → restart Emacs, no rebuild)
- eww opens on `SPC "`; **Kagi render/login in eww** (verify-at-runtime — swap `eww-search-prefix` if poor); link-hint follow; Evil keys in eww; capture-from-page flow (page + region → wl/wq → back to eww).
