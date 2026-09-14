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
| T-003 | DONE | `emacs/lisp/init-loader.el`: loads generated `enabled-features.el`, `require`s each `init-<feature>` in exact list order (no elisp sorting); absent features never load; missing module → `display-warning`, non-fatal. `init.el` wires `(require 'init-loader)` + `(my/load-enabled-features)`. |
| T-011 | DONE | `scripts/check-load.sh`: fresh `emacs --batch` load + byte-compile with `byte-compile-error-on-warn t`. Passes. Removed leftover empty `lisp/keybinding.el` (broke strict compile, off-convention). |

## Validation
- Wave 1: load test OK — `custom-file` isolated, `lisp/` on load-path, `package-enable-at-startup=nil`, backups relocated. Byte-compile clean.
- T-003 loader: order `(two one)`, `off` never loaded, `ghost` warns + non-fatal (exit 0), full init load clean.
- T-011: `scripts/check-load.sh` → "clean load, no warnings".
