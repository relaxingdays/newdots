---
created: "2026-09-16"
last_edited: "2026-09-16"
---

# Implementation — ui-presentation

Build site: context/plans/build-site-ui.md

## Status: 1/1 tasks DONE

| Task | Feature | Files |
|------|---------|-------|
| T-001 | ui-popups (transient UI window placement) | features/ui-popups.nix, emacs/lisp/init-ui-popups.el, features/default.nix |

Routes via built-in `display-buffer-alist` (zero packages): org-capture → centered
child-frame; help/helpful/describe-* → reusable right side window (~80w); vterm →
same-window (takes over current window); compilation/messages/warnings/embark/grep/
xref → bottom popup (~0.3). magit → full-frame via
`magit-display-buffer-fullframe-status-v1` in `with-eval-after-load 'magit`.

## Validation
- Sandbox-verified: `features/ui-popups.nix` parses; resolver toposort passes (27 features, `deps=[]`); module lints clean; batch-load confirms 4 rules added to `display-buffer-alist` and the `*vterm*` same-window rule is present. No F-001 concern (no leader macros).
- Deferred to `home-manager switch` + GUI: centered child-frame for capture, right side-window reuse, magit full-frame restore, vterm window takeover, bottom-popup docking + no-focus-steal. Out-of-store symlink → live on Emacs restart once the feature is registered.

## Notes / possible follow-ups on real machine
- Capture child-frame centering uses `(left . 0.5) (top . 0.4)` float params; if not perfectly centered, tweak the child-frame-parameters. org-capture may restore window config after — confirm the capture buffer honors the display rule; if not, may need an `org-capture-place-template` tweak.
- Help side-window width `80`; bottom-popup height `0.3` — adjust to taste (live edit).
