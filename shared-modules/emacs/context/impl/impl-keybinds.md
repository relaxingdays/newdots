---
created: "2026-09-15"
last_edited: "2026-09-15"
---

# Implementation — keybinds

Build site: context/plans/build-site-keybinds.md

## Status: 11/11 tasks DONE

| Task | What | Files |
|------|------|-------|
| T-001 | evil-infra: `my/localleader-def` + compile-safe `my/localleader-set`; removed global `SPC w`/`SPC q` | emacs/lisp/init-evil.el |
| T-002 | keybinds feature scaffold + R1 taxonomy (which-key group labels, `SPC SPC`, `SPC w`) | features/keybinds.nix, features/default.nix, emacs/lisp/init-keybinds.el |
| T-003 | `C-SPC` window prefix (`h/j/k/l/d/z/=/o`) + `C-hjkl` windmove + help→`<F1>` | emacs/lisp/init-keybinds.el |
| T-004 | built-in groups: +file-ops, +buffer, +project, +help, +toggle, +quit | emacs/lisp/init-keybinds.el |
| T-005 | org: `SPC oa/oc/ol` + org `,` localleader (core + `,i` insert + `,c` clock) + which-key sublabels | emacs/lisp/init-org.el |
| T-006 | lang-typst: moved preview off global `SPC p` onto `,p`; added `,c` typst-ts-compile | emacs/lisp/init-lang-typst.el |
| T-007 | lang-elisp: `,e/,b/,r` eval-defun/buffer/region | emacs/lisp/init-lang-elisp.el |
| T-008 | completion: `SPC fr` recent, `fl` line, `bb` buffer | emacs/lisp/init-completion.el |
| T-009 | magit: `SPC g`→`SPC g g` + `gb`/`gl` | emacs/lisp/init-magit.el |
| T-010 | eglot: `+code` `ca/cr/cd/cR/cf/ce` | emacs/lisp/init-eglot.el |
| T-011 | org-roam: `+notes` `nf/ni/nc/nt/nb` | emacs/lisp/init-org-roam.el |

## Validation
- Sandbox-verified: nix parse (keybinds.nix, default.nix); resolver toposort (keybinds after evil); all feature modules lint clean; `init-keybinds` batch-load confirms `C-SPC`→prefix keymap, `C-h`→windmove-left, `<F1>`→help-command, zoom-toggle defined.
- All leaf registration uses the compile-safe FUNCTIONS (`my/leader-set` / `my/localleader-set`) inside `(with-eval-after-load 'init-evil ...)`; localleader for mode maps nested under the mode's `with-eval-after-load` so the keymap exists (org/typst); `emacs-lisp-mode-map` is preloaded.
- Deferred to `home-manager switch` + a GUI frame: live per-state keybinding resolution, which-key group-label display, `windmove`/`C-SPC` splits+focus, `help`→`<F1>` in practice, and `vertico`/`consult`-backed leaves. These files are out-of-store symlinks → live on next Emacs restart, no rebuild.

## Notes / possible follow-ups on real machine
- `,c` typst compile assumes `typst-ts-compile` (typst-ts-mode command); confirm the exact command name at runtime.
- `C-SPC` overrides `set-mark-command` and `C-h` overrides the help prefix globally (intended; help on `<F1>`). Watch for any minor-mode that expected `C-h` as a prefix.
