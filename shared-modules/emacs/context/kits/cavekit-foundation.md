---
created: "2026-09-14"
last_edited: "2026-09-14"
complexity: medium
---

# Cavekit: foundation

## Scope
The shared editor UX layer both other feature domains build on: completion,
baseline editing behavior, the Evil modal layer + shared leader-key
infrastructure, appearance/theming, and the file manager. These are
**language-agnostic** capabilities — anything a programmer or note-taker relies on
regardless of the buffer's major mode.

Each requirement is one feature, delivered as a `features/<name>.nix`
(`{ enable; deps ? []; packages = epkgs: [...]; binaries ? pkgs: [...]; }`) +
`emacs/lisp/init-<name>.el` pair, registered manually in `features/default.nix`
(see [nix-integration](cavekit-nix-integration.md) R1). Feature `deps` below are
other feature names; cross-kit links are noted per requirement.

## Requirements

### R1: completion
**Description:** A fast, composable completion stack: vertical minibuffer
completion, orderless matching, annotations, `consult` commands with live preview,
in-buffer `corfu` popups fed by `cape`, `embark` actions on candidates, and a
floating centered command palette in GUI. Registers the project navigation leader
keys that mirror the user's Telescope binds.
**Acceptance Criteria:**
- [ ] Enabled closure includes `epkgs.vertico`, `epkgs.orderless`, `epkgs.marginalia`, `epkgs.consult`, `epkgs.corfu`, `epkgs.cape`, `epkgs.embark`, and `epkgs.vertico-posframe`.
- [ ] `init-completion` loads without error and `(provide 'init-completion)`.
- [ ] Minibuffer completion is vertical (`vertico-mode` active).
- [ ] `completion-styles` includes `orderless` so space-separated components match in any order (fuzzy).
- [ ] `marginalia-mode` is active (candidate annotations shown).
- [ ] `corfu` in-buffer completion popup is active (`global-corfu-mode` or equivalent) and its candidate sources include `cape` capfs.
- [ ] `consult` commands are available and use live preview (e.g. `consult-buffer`, `consult-ripgrep`, `consult-line`).
- [ ] `embark-act` is bound and can act on the current completion candidate.
- [ ] In a GUI frame, the completion palette is displayed via `vertico-posframe` (floating, centered) by default; in a terminal frame it falls back to the normal minibuffer (posframe not used).
- [ ] When the shared leader-definer is available (foundation/evil R3), these leader keys are registered: `SPC ff` -> find file in project, `SPC fg` -> ripgrep/live-grep (`consult-ripgrep`), `SPC fb` -> switch buffer, `SPC ft` -> imenu / tree-sitter symbols. The registration is **guarded** (e.g. `fboundp`/`featurep` check) so `init-completion` loads cleanly when `evil` is disabled; the underlying `consult` commands remain available regardless.
- [ ] Declares the `ripgrep` binary via the `binaries` field (nix-integration R5) so `consult` grep works; after activation `rg` is on `PATH`.
**Dependencies:** none. Soft: registers leader keys through evil's shared definer (R3) only when the `evil` feature is enabled, guarded so `completion` is not a hard consumer. Cross-kit: [nix-integration](cavekit-nix-integration.md) R5 (`ripgrep` binary); [programming](cavekit-programming.md) `eglot` surfaces its completions through this `corfu`/`cape` stack.

### R2: editing
**Description:** The editor-behavior layer mirroring the user's Neovim defaults:
`project.el`, `which-key` (built into Emacs 30), `electric-pair`, and baked-in
editing defaults (indentation, search casing, folding, on-save niceties). This is
the behavior layer on top of config-core's neutral state defaults.
**Acceptance Criteria:**
- [ ] Enabled closure includes `project.el`, `which-key`, and `electric-pair` support (the built-ins are active; any non-built-in helper appears in the closure).
- [ ] `init-editing` loads without error and `(provide 'init-editing)`.
- [ ] `which-key-mode` is active (keybinding hints appear after the leader prefix).
- [ ] `electric-pair-mode` is active (typing an opening delimiter inserts its pair).
- [ ] Default indentation is 2 spaces with no tabs: `indent-tabs-mode` is `nil`, `tab-width` is `2`, and `standard-indent` is `2`.
- [ ] Search is smartcase: case-insensitive when the query is all-lowercase, case-sensitive when it contains an uppercase char (`case-fold-search` configured for smart casing).
- [ ] Code folding is OFF by default (no fold state applied on file open).
- [ ] Format/whitespace-on-save niceties are active (e.g. trailing-whitespace handling / final-newline on save) without altering config-core's state-isolation defaults.
**Dependencies:** none. Cross-kit: [config-core](cavekit-config-core.md) R4 — this feature adds editing behavior *on top of* config-core's neutral state/isolation defaults and does not duplicate or override them.

### R3: evil
**Description:** The modal editing layer and the **shared leader-key
infrastructure** every other feature uses to register its own `SPC` bindings:
Evil + `evil-collection` (loaded per-mode to keep startup lean), `evil-surround`,
`evil-commentary`, and `general.el` as the leader-definer.
**Acceptance Criteria:**
- [ ] Enabled closure includes `epkgs.evil`, `epkgs.evil-collection`, `epkgs.evil-surround`, `epkgs.evil-commentary`, and `epkgs.general`.
- [ ] `init-evil` loads without error and `(provide 'init-evil)`.
- [ ] `evil-mode` is active (buffers start in an Evil state; normal-state editing works).
- [ ] `SPC` is the leader key in **normal, visual, and motion** states only (not insert/emacs states).
- [ ] A shared leader-definer (a `general.el`-based macro/function) is provided and exported for other features to register `SPC` bindings; foundation/completion (R1), foundation/dired (R5), and programming features use it.
- [ ] Global leader binds owned here work: `SPC w` -> save buffer, `SPC q` -> quit.
- [ ] `;` and `:` are swapped so `;` triggers `evil-ex` and `:` performs the former `;` (repeat find).
- [ ] `evil-collection` integrations load **per major-mode** (lazily), not eagerly at startup (verifiable: `evil-collection-init` is not called globally/eagerly).
- [ ] `evil-surround` and `evil-commentary` operators are available in normal/visual state.
**Dependencies:** none. Cross-kit: consumed by [programming](cavekit-programming.md) (`magit` `SPC g`, `lang-typst` `SPC p`) and by R1/R5 here for their leader binds.

### R4: appearance
**Description:** Theming and visual chrome. Install all four theme families but
apply Catppuccin Mocha as the default, loaded early to avoid a
flash-of-unstyled-frame; other themes remain available for `load-theme`. Plus
modeline, relative line numbers, current-line highlight, and delimiter coloring.
**Acceptance Criteria:**
- [ ] Enabled closure includes `epkgs.ef-themes`, `epkgs.doom-themes`, `epkgs.catppuccin-theme`, `epkgs.doom-modeline`, and `epkgs.rainbow-delimiters`; `modus-themes` is available (built into Emacs 30).
- [ ] `init-appearance` loads without error and `(provide 'init-appearance)`.
- [ ] `catppuccin-mocha` is the active theme after startup (`custom-enabled-themes` contains the Catppuccin theme with the mocha flavor).
- [ ] Flash-of-unstyled-frame is mitigated: the initial frame's background/foreground are pre-painted to the default theme's base colors in `early-init.el` (before the first frame is displayed), and the full theme is applied by this feature during init. (Loading the *full* theme in early-init is deferred to the in-store-symlink endgame — see nix-integration R4 — because feature modules are gated/loaded during init, not early-init.)
- [ ] Only the active variant is *loaded*; the other families are installed and available to `load-theme` but not enabled at startup.
- [ ] `doom-modeline-mode` is active.
- [ ] Line numbers are displayed relative (`display-line-numbers-mode` with `display-line-numbers` set to `relative`).
- [ ] `hl-line-mode` highlights the current line.
- [ ] `rainbow-delimiters-mode` colors nested delimiters in programming buffers.
**Dependencies:** none. Cross-kit: none (chrome only).

### R5: dired
**Description:** A modern file-manager frontend via `dirvish` (edit-directory-as-buffer
and file preview, mirroring the user's Oil.nvim workflow), with a leader key to
open it at the current directory.
**Acceptance Criteria:**
- [ ] Enabled closure includes `epkgs.dirvish`.
- [ ] `init-dired` loads without error and `(provide 'init-dired)`.
- [ ] `dirvish` is the active dired frontend (`dirvish-override-dired-mode` or equivalent), providing file preview and editable-directory buffers.
- [ ] When the shared leader-definer is available (R3), `SPC d` opens dirvish at the current buffer's directory; the registration is **guarded** so `init-dired` loads cleanly when `evil` is disabled (dirvish itself remains usable via `M-x`).
- [ ] Criterion note: `SPC d` is a **leader** binding in normal/visual/motion state and is distinct from Evil's `d` operator (which still deletes); pressing `d` alone in normal state is unaffected.
**Dependencies:** none. Soft: `SPC d` registered via evil's shared definer (R3) when present; feature loads without `evil`. Cross-kit: none.

## Out of Scope
- Any language-specific behavior: LSP, tree-sitter grammars, per-language modes, git porcelain, devshells (see [programming](cavekit-programming.md)).
- Org / note-taking / export (see [notetaking](cavekit-notetaking.md)).
- The startup bootstrap, module loader, and neutral state defaults (see [config-core](cavekit-config-core.md)).
- The Nix registry/resolver mechanics and the `binaries` schema itself (see [nix-integration](cavekit-nix-integration.md)); this kit only *declares* the `ripgrep` binary it needs.

## Cross-References
- See also: [cavekit-config-core.md](cavekit-config-core.md) — loader/bootstrap that requires these `init-<feature>` modules; R2 (editing) builds on config-core R4 defaults.
- See also: [cavekit-nix-integration.md](cavekit-nix-integration.md) — registry (R1) that installs these packages and R5 that resolves the `ripgrep` binary declared by R1 (completion).
- See also: [cavekit-programming.md](cavekit-programming.md) — its `eglot` completions surface through R1's `corfu`/`cape`; its features register leader binds via R3's shared definer.
- See also: [cavekit-notetaking.md](cavekit-notetaking.md) — builds on this UX layer.

## Validation Notes
- Checkable in-sandbox: package presence in the enabled closure (`nix-instantiate` / eval of `features/*`), and per-feature clean load + mode/keybinding/theme state via `emacs --batch` loading the module.
- Requires a real `home-manager switch` to fully verify: `rg` on `PATH` (R1 binary), GUI-only `vertico-posframe` floating behavior (R1), and flash-free early theme application in a real frame (R4).

## Changelog
- 2026-09-14: Initial draft (completion, editing, evil, appearance, dired).

## Changes
- 2026-09-14: Reworded R4 AC4 (flash-of-unstyled-frame) to match the achievable
  implementation — early-init frame-color pre-paint + full theme applied during
  init — after inspection found the original "load theme before first frame"
  wording unachievable within a feature module gated/loaded at init time
  (finding F-003). Full-theme-in-early-init noted as the in-store endgame.
- 2026-09-16: [cavekit-polish.md](cavekit-polish.md) R5 extends R3's
  `evil-collection-mode-list` (adds `org`, `org-agenda`) to fix Evil agenda
  navigation — a tweak to this feature, no new feature/package.
- 2026-09-16: [cavekit-browsing.md](cavekit-browsing.md) R3 extends R3's
  `evil-collection-mode-list` (adds `eww`) for Evil-navigable browsing — a tweak
  to this feature, no new feature/package.
