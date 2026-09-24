---
created: "2026-09-16"
last_edited: "2026-09-16"
complexity: medium
---

# Cavekit: polish

## Scope
Quality-of-life refinements to the shared editor: icon glyphs across completion and
the file manager, richer help buffers, a visual undo tree, editable-grep + embark↔consult
glue, and one Evil-integration fix for Org/agenda navigation. These build on the
[foundation](cavekit-foundation.md) UX layer and refine the existing
[keybinds](cavekit-keybinds.md) `+help` group.

This is a **personal** config where the concrete package/key/command mapping IS the
deliverable, so this kit names specific packages, keys, and commands by design; the
requirement tables are acceptance data.

Target: Emacs 30.2, **GUI-only**, Evil + `general.el`, Nix-managed (emacs-overlay
`epkgs`). Each feature is delivered as a `features/<name>.nix`
(`{ enable = true; deps ? [ ]; packages = epkgs: [ ... ]; binaries ? pkgs: [ ... ]; }`)
+ `emacs/lisp/init-<name>.el` (ending in `(provide 'init-<name>)`), registered
manually in `features/default.nix` (see [nix-integration](cavekit-nix-integration.md)
R1). Non-Emacs packages (fonts) are declared via the `binaries` field and resolved by
[nix-integration](cavekit-nix-integration.md) R5.

Leader keys are registered via the compile-safe **function** `my/leader-set` inside
`(with-eval-after-load 'init-evil ...)`, NEVER the `*-def` macros (the F-001 rule —
see Validation Notes). R5 is **not** a new feature: it is a tweak to the existing
`evil` feature ([foundation](cavekit-foundation.md) R3).

## Requirements

### R1: nerd-icons
**Description:** Nerd-font icon glyphs across the UI: file/mode icons plus icon
annotations in the minibuffer (marginalia) and the `corfu` popup, and icons in
`dirvish`. Requires an installed **Nerd Font** to render — without it, icons show as
tofu/boxes.
**Acceptance Criteria:**
- [ ] `features/nerd-icons.nix` returns `{ enable = true; deps = [ "completion" "dired" ]; packages = epkgs: [ epkgs.nerd-icons epkgs.nerd-icons-completion epkgs.nerd-icons-corfu ]; binaries = pkgs: [ pkgs.nerd-fonts.symbols-only ]; }` and is added to the imports list (nix-integration R1).
- [ ] `init-nerd-icons` loads without error and `(provide 'init-nerd-icons)`.
- [ ] `nerd-icons-completion-mode` is active so minibuffer/marginalia candidates get icon annotations (foundation R1).
- [ ] `nerd-icons-corfu-formatter` (or equivalent) is added to `corfu-margin-formatters` so `corfu` candidates get icons (foundation R1).
- [ ] `dirvish` uses `nerd-icons` for its file icons (foundation R5) — dirvish's icon attribute resolves to nerd-icons, not all-the-icons.
- [ ] The `corfu-margin-formatters` / `marginalia` / `dirvish` integrations are wired load-safely (each inside a `with-eval-after-load` of the owning package, or guaranteed by the declared deps below) so `init-nerd-icons` never errors with a void variable regardless of module load order.
- [ ] Declares a Nerd Font via the `binaries` field (nix-integration R5) — resolved: `pkgs.nerd-fonts.symbols-only`. NOTE: a font is not a `PATH` binary; on darwin the resolved `home.packages` entry is font-linked into `~/Library/Fonts/HomeManager` by home-manager (not `PATH`), which is what makes glyphs render. Flag verify-at-switch (rendering is GUI-deferred).
- [ ] `deps` = `[ "completion" "dired" ]` (both always-enabled foundation features, so nix-integration R2 strict validation passes and toposort guarantees they load before `nerd-icons`).
**Dependencies:** completion (foundation R1), dired (foundation R5). Cross-kit: [foundation](cavekit-foundation.md) R1 (marginalia/corfu), R5 (dirvish); [nix-integration](cavekit-nix-integration.md) R5 (Nerd Font, provisioned via `home.packages` font-linking on darwin, not `PATH`).

### R2: helpful
**Description:** `helpful` richer help buffers, applied via **command remapping** so
it transparently upgrades the existing `+help` leader group (keybinds R4) without an
ordering fight — the `SPC h f/v/k` leaves stay bound to the `describe-*` commands and
resolve to the `helpful-*` equivalents through the remap.
**Acceptance Criteria:**
- [ ] `features/helpful.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ epkgs.helpful ]; }` and is added to the imports list (nix-integration R1).
- [ ] `init-helpful` loads without error and `(provide 'init-helpful)`.
- [ ] Command remaps are installed on the global map: `[remap describe-function]` -> `helpful-callable`, `[remap describe-variable]` -> `helpful-variable`, `[remap describe-key]` -> `helpful-key`, `[remap describe-command]` -> `helpful-command`.
- [ ] Because of the remap, the keybinds `+help` leaves `SPC h f/v/k` (bound to `describe-function`/`describe-variable`/`describe-key`) resolve to the `helpful-*` commands — WITHOUT this feature rebinding those leaves (no leader-key registration in this module).
- [ ] `deps` = `[ ]`.

Help remaps (helpful-owned; transparently upgrade the keybinds `+help` group):

| Remapped command | Resolves to | Reached via |
|------------------|-------------|-------------|
| `describe-function` | `helpful-callable` | `SPC h f` |
| `describe-variable` | `helpful-variable` | `SPC h v` |
| `describe-key` | `helpful-key` | `SPC h k` |
| `describe-command` | `helpful-command` | (M-x / `<F1>`) |

**Dependencies:** none. Cross-kit: [keybinds](cavekit-keybinds.md) R4 (`+help` group — transparently upgraded via remap, NOT rebound); [foundation](cavekit-foundation.md) R3 (evil).

### R3: vundo
**Description:** `vundo` visual undo-tree UI layered over Emacs's built-in undo
(`evil-undo-system` is `undo-redo`, foundation R3) — no `undo-tree` package.
**Acceptance Criteria:**
- [ ] `features/vundo.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ epkgs.vundo ]; }` and is added to the imports list (nix-integration R1).
- [ ] `init-vundo` loads without error and `(provide 'init-vundo)`.
- [ ] The closure adds `epkgs.vundo` only — no `undo-tree` (vundo visualizes the built-in undo history).
- [ ] `SPC u` opens `vundo`, self-registered by this feature via `my/leader-set` inside `(with-eval-after-load 'init-evil ...)`; registration is compile-safe (F-001 rule) and the module loads cleanly when `evil` is disabled.
- [ ] `deps` = `[ ]`.

Leader leaf (vundo-owned; new top-level leaf):

| Key | Command |
|-----|---------|
| `SPC u` | `vundo` |

**Dependencies:** none. Cross-kit: [keybinds](cavekit-keybinds.md) (adds the `SPC u` top-level leaf); [foundation](cavekit-foundation.md) R3 (evil `undo-redo` system vundo visualizes).

### R4: completion-extras
**Description:** Two completion add-ons: `embark-consult` (embark↔consult glue,
auto-loaded after both) and `wgrep` (editable grep buffers, e.g. an `embark-export`ed
grep made writable and applied with `C-c C-p`).
**Acceptance Criteria:**
- [ ] `features/completion-extras.nix` returns `{ enable = true; deps = [ "completion" ]; packages = epkgs: [ epkgs.embark-consult epkgs.wgrep ]; }` and is added to the imports list (nix-integration R1).
- [ ] `init-completion-extras` loads without error and `(provide 'init-completion-extras)`.
- [ ] `embark-consult` is wired to load after both `embark` and `consult` (e.g. via `with-eval-after-load`/`:after`), providing the embark↔consult integration.
- [ ] `wgrep` is available so an exported grep buffer can be made editable and applied (`C-c C-p` / `wgrep-change-to-wgrep-mode`).
- [ ] `deps` = `[ "completion" ]` (strict dep on the foundation completion feature; nix-integration R2 validation).
**Dependencies:** completion (foundation R1). Cross-kit: [foundation](cavekit-foundation.md) R1 (embark/consult stack); [nix-integration](cavekit-nix-integration.md) R2 (strict dep-closure validation/order).

### R5: evil-collection for org / org-agenda (evil-feature tweak)
**Description:** A **tweak to the existing `evil` feature** ([foundation](cavekit-foundation.md)
R3), NOT a new feature: add `org` and `org-agenda` to `evil-collection-mode-list` in
`init-evil.el` so Org and the agenda get Evil-friendly bindings (fixes agenda
navigation under Evil). No new `features/*.nix`, no new package.
**Acceptance Criteria:**
- [ ] `evil-collection-mode-list` in `init-evil.el` includes `org` and `org-agenda` (added to the existing per-mode list; foundation R3's lazy per-mode `evil-collection-init` wiring is unchanged).
- [ ] No new feature file and no new package are introduced by this requirement (it edits the existing `evil` feature only).
- [ ] Agenda navigation under Evil works (deferred verify — see Validation Notes).
**Dependencies:** [foundation](cavekit-foundation.md) R3 (owns the `evil` feature and `evil-collection-mode-list`). Cross-kit: [notetaking](cavekit-notetaking.md) R1 (Org/agenda whose navigation this fixes).

## Out of Scope
- The base completion stack, Evil/leader infrastructure, themes, and the file-manager
  frontend themselves (see [foundation](cavekit-foundation.md)); this kit only *refines*
  them (icons, help remap, extras) and adds one Evil-integration entry (R5).
- The `+help` group definition and leader-key infrastructure (see [keybinds](cavekit-keybinds.md)
  R4 and [foundation](cavekit-foundation.md) R3); R2 upgrades `+help` via remap without
  rebinding, and R3 adds only the `SPC u` leaf.
- Org note-taking behavior itself (see [notetaking](cavekit-notetaking.md)); R5 only
  adds Org/agenda to the Evil integration list.
- The Nix registry/resolver mechanics and the `binaries` schema itself (see
  [nix-integration](cavekit-nix-integration.md)); this kit only *declares* the Nerd Font it needs.

## Cross-References
- See also: [cavekit-foundation.md](cavekit-foundation.md) — R1 (completion: marginalia/corfu icons in R1; embark/consult in R4), R3 (evil: `my/leader-set` for R3; R5 edits `evil-collection-mode-list`), R5 (dired: dirvish icons in R1).
- See also: [cavekit-keybinds.md](cavekit-keybinds.md) — R4 (`+help` group transparently upgraded by helpful's remap in R2, not rebound); the `SPC u` top-level leaf added by vundo (R3).
- See also: [cavekit-notetaking.md](cavekit-notetaking.md) — R1 (org/agenda) whose Evil navigation R5 fixes.
- See also: [cavekit-nix-integration.md](cavekit-nix-integration.md) — R1 registers the nerd-icons/helpful/vundo/completion-extras features; R2 validates completion-extras' strict dep; R5 resolves the Nerd Font declared by R1.

## Validation Notes
- Checkable in-sandbox (`nix-instantiate` / eval of `features/*`, `emacs --batch`, lint, grep of the module sources): package presence in the enabled closure (and dep-closure/order for completion-extras' `deps = [ "completion" ]`); each `init-<name>` loads clean and `(provide ...)`s; the mode/formatter/remap/keybind forms are present (`nerd-icons-completion-mode`, `corfu-margin-formatters` entry, dirvish icon = nerd-icons, the four `[remap describe-*]` global binds, `SPC u` -> `vundo` via the `my/leader-set` FUNCTION, `embark-consult`/`wgrep` load wiring); `evil-collection-mode-list` contains `org` and `org-agenda` (R5).
- **F-001-class rule:** leaf registration (R3's `SPC u`) MUST use the FUNCTION `my/leader-set`, never the `my/leader-def` macro (undefined at the module's compile time → `invalid-function` at runtime).
- Requires a real `home-manager switch` + a GUI frame to fully verify: **Nerd Font rendering** — glyphs appear as icons, not boxes, in marginalia/corfu/dirvish (R1, verify-at-switch); helpful buffers actually opening from `SPC h f/v/k` via the remap (R2); the `vundo` tree UI (R3); an `embark-export` -> `wgrep` editable-grep round-trip (R4); Evil agenda navigation (R5, GUI-deferred).

## Changelog
- 2026-09-16: Initial draft (nerd-icons, helpful, vundo, completion-extras, and the
  evil-feature tweak adding org/org-agenda to `evil-collection-mode-list`). Resolved
  ambiguity: Nerd Font declared as `pkgs.nerd-fonts.symbols-only` (minimal
  icon-glyph coverage; a full Nerd Font could substitute) — rendering flagged
  verify-at-switch.
