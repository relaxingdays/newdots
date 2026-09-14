---
created: "2026-09-14"
last_edited: "2026-09-14"
domain: config-core
---

# Implementation Tracking: config-core

Build site: context/plans/build-site.md

| Task | Status | Notes |
|------|--------|-------|
| T-001 | DONE | `emacs/early-init.el`: `package-enable-at-startup nil`; GC → most-positive-fixnum during startup, restored to ~32MiB via `emacs-startup-hook`; pre-frame UI chrome only (menu/tool/scroll bars off, no startup screen). No module loading. |
| T-002 | DONE | `emacs/init.el`: adds `lisp/` to `load-path`, `(require 'core-defaults)`, loads isolated `custom-file` if present, marked insertion point for the loader (T-003). Sole entry point. Loads clean. |
| T-004 | DONE | Convention documented in `emacs/README.md`; 2 stub modules `lisp/init-example-a.el` (no deps) and `lisp/init-example-b.el` (dep on example-a), each ending in `(provide 'init-<feature>)`. |
| T-005 | DONE | `emacs/lisp/core-defaults.el`: `custom-file` → `$XDG_STATE_HOME/emacs/custom.el`; backups/auto-saves/lockfiles relocated under state dir; UTF-8 via prefer/set-default/set-language-environment. No tracked file dirtied. |
| T-003 | PENDING | Tier 4 — module loader (blocked by T-002, T-009). |
| T-011 | PENDING | Tier 5 — clean-load verification (blocked by T-003, T-004, T-005, T-010). |

## Validation (wave 1)
- Load test: `emacs -Q --batch` with `user-emacs-directory=emacs/`, loaded `early-init.el` + `init.el` → OK. `custom-file` isolated, `lisp/` on load-path, `package-enable-at-startup=nil`, backups relocated.
- Byte-compile of all 5 elisp files: exit 0, no warnings.
