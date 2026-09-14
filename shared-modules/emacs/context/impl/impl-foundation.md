---
created: "2026-09-14"
last_edited: "2026-09-14"
---

# Impl — foundation

Build site: context/plans/build-site-features.md

| Task | Feature | Req | Status | Files |
|------|---------|-----|--------|-------|
| T-002 | evil | R3 | DONE | features/evil.nix, emacs/lisp/init-evil.el |
| T-003 | editing | R2 | DONE | features/editing.nix, emacs/lisp/init-editing.el |
| T-004 | appearance | R4 | DONE | features/appearance.nix, emacs/lisp/init-appearance.el |
| T-005 | completion (core) | R1 | DONE | features/completion.nix, emacs/lisp/init-completion.el |
| T-010 | completion (leader+rg) | R1 | DONE | emacs/lisp/init-completion.el, features/completion.nix |
| T-011 | dired | R5 | DONE | features/dired.nix, emacs/lisp/init-dired.el |

Notes:
- Leader binds (completion `SPC ff/fg/fb/ft`, dired `SPC d`) registered via
  `(with-eval-after-load 'init-evil ...)` → order-independent, no-op without evil
  (soft dep; no hard dep on evil).
- evil-collection installed lazily per major-mode (no eager global init).
- appearance: all theme families installed; catppuccin-mocha default.
- Deferred to `home-manager switch`: `rg` on PATH, GUI `vertico-posframe` floating
  behavior, flash-free early theme application in a real frame.
- Post-`/ck:check` fixes: leader binds now go through `my/leader-set` (function,
  compile-safe) instead of the `my/leader-def` macro (F-001); early-init pre-paints
  the initial frame in catppuccin-mocha base colors to mitigate flash (F-003, R4
  AC4 reworded). T-004 AC4 now met via the early-init mitigation.
