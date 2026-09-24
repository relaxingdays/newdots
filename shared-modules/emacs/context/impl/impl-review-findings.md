---
created: "2026-09-14"
last_edited: "2026-09-25"
---

# Review Findings — build-site-browsing.md (/ck:check 2026-09-25)

Verdict: **APPROVE** — coverage 19/19 (100%), 0 P0/P1/P2, 2 P3 (cosmetic). Verifier: 0 stub/partial, no falsely-complete. No scope-bleed, no over-build (eww-only honored).

| Finding | Severity | File | Status |
|---------|----------|------|--------|
| B-001: redundant `(org-store-link nil)` in `my/eww-capture` — org-capture also auto-stores `%a`; comment overstated necessity | P3 | emacs/lisp/init-browsing.el:47 | FIXED (comment reworded; defensive call kept — idempotent) |
| B-002: plan text said `define-key on eww-mode-map`; impl uses `general-define-key` (better, F-001-permitted) | P3 | context/plans/build-site-browsing.md | FIXED (plan wording reconciled) |
| B-003: R5 left `f`/`c` vs evil-collection-eww precedence implicit (resolves deterministically — browsing wins in both load orders) | P3 (kit gap) | context/kits/cavekit-browsing.md R5 | FIXED (added explicit R5 AC + Changes note) |

# Review Findings — build-site-features.md (/ck:check)

| Finding | Severity | File | Status |
|---------|----------|------|--------|
| F-001: `my/leader-def` macro called from consumers' compiled code → leader keys break on session 2+ (native-comp) | P1 | emacs/lisp/init-evil.el + completion/dired/magit/lang-typst | FIXED |
| F-002: JS tree-sitter remap guarded by grammar `js` (should be `javascript`) → never activates | P2 | emacs/lisp/init-treesit.el | FIXED |
| F-003: theme loaded in init phase, not early-init → flash-of-unstyled-frame | P2 | emacs/lisp/init-appearance.el, emacs/early-init.el | FIXED (early-init pre-paint) + kit R4 AC4 reworded |
| F-004: resolver disabled-exclusion assert vacuous; dedup tested on string mock | P3 | scripts/check-resolver.sh | FIXED (added disabled fixture) |
| F-005: `~/org/` not ensured → capture/agenda error on fresh machine | P3 | emacs/lisp/init-org.el | FIXED |
| F-006: dead `package-enable-at-startup` re-set in init.el | P3 | emacs/init.el | FIXED |
| F-007: org-roam autosync activates on first roam command, not startup | P3 | emacs/lisp/init-org-roam.el | ACCEPTED (idiomatic `:commands` defer; enabling triggers full sync) |
| F-008: typst-ts-mode/typst-preview/ox-typst epkgs attrs unverified without real eval | P3 (low conf) | features/lang-typst.nix, features/org-typst.nix | OPEN — pre-`home-manager switch` checklist |

## Post-`home-manager switch` runtime fixes (first real activation)
| Finding | Severity | File | Status |
|---------|----------|------|--------|
| F-009: `global-corfu-mode`/`vertico-mode`/`marginalia-mode` called in `:init` (before package load) → void | P1 | emacs/lisp/init-completion.el | FIXED (moved to `:config`) |
| F-010: `dirvish-override-dired-mode` called in `:init` → void | P1 | emacs/lisp/init-dired.el | FIXED (moved to `:config`) |
| F-011: `treesit-ready-p` used without `(require 'treesit)` → void | P1 | emacs/lisp/init-treesit.el | FIXED (added require; verified via batch load) |

Root cause (F-009..F-011): mode-enabling / library functions were called in `:init`
or at top level before the owning library was loaded. Rule applied: enable global
modes in `:config` (runs after the package is required); `(require)` built-in libs
whose functions are used at load time. These files are out-of-store symlinks, so the
fix is live on next Emacs start — no `home-manager switch` needed.

## Notes
- F-001 fix: `init-evil` now exposes `my/leader-set` (a **function**, built on the
  autoloaded `general-define-key` macro). Feature modules call the function, so no
  runtime-defined macro is referenced from their compiled code. The
  `my/leader-def` macro is retained for interactive/advanced use only.
- F-008 is the only OPEN item; it can only be confirmed by evaluating the pinned
  emacs-overlay (`nix eval`) or by running `home-manager switch`. `catppuccin-theme`,
  `nix-ts-mode`, and `treesit-grammars.with-all-grammars` are higher-confidence
  correct; the three Typst-related attrs are the ones to double-check.
