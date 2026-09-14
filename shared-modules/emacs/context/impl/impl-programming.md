---
created: "2026-09-14"
last_edited: "2026-09-14"
---

# Impl — programming

Build site: context/plans/build-site-features.md

| Task | Feature | Req | Status | Files |
|------|---------|-----|--------|-------|
| T-006 | eglot | R1 | DONE | features/eglot.nix, emacs/lisp/init-eglot.el |
| T-007 | treesit | R2 | DONE | features/treesit.nix, emacs/lisp/init-treesit.el |
| T-012 | magit | R3 | DONE | features/magit.nix, emacs/lisp/init-magit.el |
| T-013 | devshell | R4 | DONE | features/devshell.nix, emacs/lisp/init-devshell.el |
| T-014 | lang-nix | R5 | DONE | features/lang-nix.nix, emacs/lisp/init-lang-nix.el |
| T-008 | lang-elisp | R6 | DONE | features/lang-elisp.nix, emacs/lisp/init-lang-elisp.el |
| T-015 | lang-typst | R7 | DONE | features/lang-typst.nix, emacs/lisp/init-lang-typst.el |

Notes:
- eglot completions routed through corfu/cape (orderless capf); per-language
  `eglot-ensure` hooks + `eglot-server-programs` live in lang-nix (nixd) and
  lang-typst (tinymist).
- treesit grammars provided by Nix (`treesit-grammars.with-all-grammars`); legacy
  modes remapped to `*-ts-mode` guarded by `treesit-ready-p`.
- devshell: envrc-global-mode on `after-init`; buffer-local project env.
- magit `SPC g`, lang-typst `SPC p` — guarded leader binds (soft evil dep).
- Deferred to `home-manager switch`: LSP binaries on PATH (nixd/tinymist),
  git/direnv on PATH, live LSP sessions, `.typ`/`.nix` ts-mode activation with
  real grammars, typst live preview, real `.envrc` buffer-local env.
