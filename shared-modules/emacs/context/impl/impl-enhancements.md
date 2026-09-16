---
created: "2026-09-16"
last_edited: "2026-09-16"
---

# Implementation — enhancements (writing / polish / tooling)

Build site: context/plans/build-site-enhancements.md

## Status: 11/11 tasks DONE

| Task | Feature | Files |
|------|---------|-------|
| T-001 | pdf-tools (view PDFs; `.pdf`→pdf-view-mode, fit-page) | features/pdf-tools.nix, emacs/lisp/init-pdf-tools.el |
| T-002 | jinx (spell; hooks text/org/typst; `SPC t s`; enchant+en_US) | features/jinx.nix, emacs/lisp/init-jinx.el |
| T-003 | olivetti (focus; `SPC t z`; body-width 100) | features/olivetti.nix, emacs/lisp/init-olivetti.el |
| T-004 | tempel (+tempel-collection; capf; templates.eld) | features/tempel.nix, emacs/lisp/init-tempel.el |
| T-005 | nerd-icons (marginalia/corfu/dirvish, load-safe; deps completion+dired; symbols-only font) | features/nerd-icons.nix, emacs/lisp/init-nerd-icons.el |
| T-006 | helpful (`[remap describe-*]`→helpful-*) | features/helpful.nix, emacs/lisp/init-helpful.el |
| T-007 | vundo (`SPC u`) | features/vundo.nix, emacs/lisp/init-vundo.el |
| T-008 | completion-extras (embark-consult+wgrep; deps completion) | features/completion-extras.nix, emacs/lisp/init-completion-extras.el |
| T-009 | evil tweak: org/org-agenda → evil-collection-mode-list | emacs/lisp/init-evil.el |
| T-010 | vterm (`SPC '`; fish shell) | features/vterm.nix, emacs/lisp/init-vterm.el |
| T-011 | workspaces (tabspaces+tab-bar; `C-SPC S/K/r`) | features/workspaces.nix, emacs/lisp/init-workspaces.el |

Registry: 10 features added to features/default.nix (26 total).

## Validation
- Sandbox-verified: all 10 new `features/*.nix` parse; resolver toposort + dedup pass with new deps (`nerd-icons`=[completion,dired], `completion-extras`=[completion]) and new binaries (asserts: enchant present, nerd-symbols present, typst still deduped to one); all feature modules lint clean (parens/lexical-binding/provide). check-resolver.sh mock extended for enchant/hunspellDicts/nerd-fonts.
- Keybinds registered via compile-safe FUNCTIONS: `SPC t s/t z/u/'` via `my/leader-set`; `C-SPC S/K/r` via `define-key` on `my/window-map` inside `(with-eval-after-load 'init-keybinds ...)`; helpful upgrades `+help` via `[remap describe-*]` (no leader rebind). All inside `with-eval-after-load` → load-order-independent, no-op without evil/keybinds. nerd-icons integrations wrapped in `with-eval-after-load` of marginalia/corfu/dirvish → load-safe.
- Deferred to `home-manager switch` + GUI (out-of-store symlinks → live on Emacs restart once the features are registered): real PDF render (epdfinfo), enchant en_US dict discovery, Nerd Font glyph rendering, vterm C-module build + fish terminal, live keybinds/which-key, tabspaces switching, olivetti centering, evil agenda nav.

## Activation caveats (handle at `home-manager switch`)
- **jinx dictionary:** `enchant` + `hunspellDicts.en_US` are in `home.packages`, but enchant may need a `DICPATH`/backend nudge to discover the hunspell dict on Nix. If `jinx-mode` errors "no dictionary", set `DICPATH`/`ENCHANT_CONFIG_DIR` or install an aspell backend.
- **Nerd Font:** `nerd-fonts.symbols-only` is in `home.packages`; on darwin home-manager links it into `~/Library/Fonts/HomeManager`. If icons show as boxes, confirm the font is registered / set the default face font to a Nerd Font.
- **tempel:** `templates.eld` under `~/.config/emacs/` is optional (no error if absent); create it for custom templates.
