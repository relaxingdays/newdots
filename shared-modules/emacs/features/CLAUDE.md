# Feature registry (Nix)

Declarative per-feature package + dependency registry, consumed by ../default.nix.

Implements:
- cavekit-nix-integration.md R1 (per-feature registry, manual imports), R2 (filter/validate/toposort/emit), R3 (config resolution via ../default.nix)

Build tasks: T-006, T-007, T-008, T-009 (build-site.md)

Layout: `<name>.nix` = one feature (`{ enable; deps ? []; packages; binaries ? pkgs: []; }`); `default.nix` = manual imports list; `resolve.nix` = pure resolver (filter, strict dep validation, `lib.toposort`, package union, binary union+dedup, ordered list text). `<name>` matches ../emacs/lisp/init-<name>.el.

## R5 binaries + feature set (build-site-features.md)

- cavekit-nix-integration.md R5: optional `binaries = pkgs: [...]` per feature;
  `resolve.nix` unions + dedups across enabled features into `resolved.binaries`,
  wired to `home.packages` in ../default.nix. Build tasks: T-001, T-018.
  Guarded by `../scripts/check-resolver.sh` (toposort + dedup asserts).
- 26 registered features: `completion, editing, evil, appearance, dired, keybinds`
  (foundation); `eglot, treesit, magit, devshell, lang-nix, lang-elisp, lang-typst`
  (programming); `org, org-roam, org-typst` (notetaking); `pdf-tools, jinx, olivetti,
  tempel` (writing); `nerd-icons, helpful, vundo, completion-extras` (polish);
  `vterm, workspaces` (tooling); `ui-popups` (ui-presentation); `typography,
  org-modern` (visuals — JetBrains Mono font + org-modern/variable-pitch). `keybinds`
  (`deps=[evil]`, no package) owns the central keybinding scheme — cavekit-keybinds.md,
  ../emacs/lisp/init-keybinds.el. `ui-popups` (no package) owns transient-buffer
  placement via display-buffer-alist — cavekit-ui-presentation.md.
- Enhancement binaries (build-site-enhancements.md, R5): `enchant`+`hunspellDicts.en_US`
  (jinx), `nerd-fonts.symbols-only` (nerd-icons). `nerd-icons` `deps=[completion dired]`,
  `completion-extras` `deps=[completion]`. Cavekits: cavekit-{writing,polish,tooling}.md.
- Binaries declared: ripgrep (completion), git (magit), direnv (devshell),
  nixd (lang-nix), tinymist+typst (lang-typst), typst (org-typst; deduped).
