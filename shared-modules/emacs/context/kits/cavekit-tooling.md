---
created: "2026-09-16"
last_edited: "2026-09-16"
complexity: medium
---

# Cavekit: tooling

## Scope
In-editor tooling for terminal work and project workspaces: an embedded terminal
(`vterm`) and per-project workspaces (`tabspaces` over the built-in `tab-bar`). These
build on the [foundation](cavekit-foundation.md) completion UI and extend the
[keybinds](cavekit-keybinds.md) `C-SPC` window-management prefix.

This is a **personal** config where the concrete package/key/command mapping IS the
deliverable, so this kit names specific packages, keys, and commands by design; the
requirement tables are acceptance data.

Target: Emacs 30.2, **GUI-only**, Evil + `general.el`, Nix-managed (emacs-overlay
`epkgs`). Each feature is delivered as a `features/<name>.nix`
(`{ enable = true; deps ? [ ]; packages = epkgs: [ ... ]; binaries ? pkgs: [ ... ]; }`)
+ `emacs/lisp/init-<name>.el` (ending in `(provide 'init-<name>)`), registered
manually in `features/default.nix` (see [nix-integration](cavekit-nix-integration.md) R1).

`SPC` leader keys are registered via the compile-safe **function** `my/leader-set`
inside `(with-eval-after-load 'init-evil ...)`, NEVER the `*-def` macros (the F-001
rule — see Validation Notes). Window-prefix keys are added to the `my/window-map`
defvar (the `C-SPC` window prefix owned by [keybinds](cavekit-keybinds.md) R2) via
`(with-eval-after-load 'init-keybinds (define-key my/window-map (kbd "K") #'cmd))` —
plain `define-key` on that keymap, not a leader binding.

## Requirements

### R1: vterm
**Description:** `vterm`, a fast terminal emulator backed by a native C module (Nix
compiles the module at build time, so no runtime binary is declared), running the
user's `fish` shell, opened from a top-level leader key.
**Acceptance Criteria:**
- [ ] `features/vterm.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ epkgs.vterm ]; }` and is added to the `features/default.nix` imports list (nix-integration R1).
- [ ] `init-vterm` loads without error and `(provide 'init-vterm)`.
- [ ] Declares **no** runtime binary: the C module is compiled by Nix with the `epkgs.vterm` package; the `binaries` field is omitted/empty.
- [ ] `vterm-shell` is set to the user's `fish` shell (resolved: `vterm` launches `fish` rather than the default `$SHELL`).
- [ ] `SPC '` opens `vterm`, self-registered by this feature via `my/leader-set` inside `(with-eval-after-load 'init-evil ...)`; registration is compile-safe (F-001 rule) and the module loads cleanly when `evil` is disabled.
- [ ] The `vterm` command is a **bound autoloaded command**: the use-package form lists `:commands (vterm …)` so `vterm` resolves as a command even when package-level autoloads are not active (fixes the `SPC '` → "vterm is not a command" failure).
- [ ] `deps` = `[ ]`.

Leader leaf (vterm-owned; new top-level leaf):

| Key | Command |
|-----|---------|
| `SPC '` | `vterm` |

**Dependencies:** none. Cross-kit: [keybinds](cavekit-keybinds.md) (adds the `SPC '` top-level leaf); [foundation](cavekit-foundation.md) R3 (evil `my/leader-set`).

### R2: workspaces
**Description:** Per-project workspaces via `tabspaces` layered on the built-in
`tab-bar`: each workspace is a tab with its own isolated buffer list. Switch/create,
close, and rename are bound under the `C-SPC` window-management prefix. The
switch-or-create picker reads a workspace name through `completing-read`, so it flows
through foundation's `vertico`/`orderless` UI.
**Acceptance Criteria:**
- [ ] `features/workspaces.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ epkgs.tabspaces ]; }` and is added to the imports list (nix-integration R1).
- [ ] `init-workspaces` loads without error and `(provide 'init-workspaces)`.
- [ ] `tab-bar-mode` (built-in) and `tabspaces-mode` are active so a workspace is a tab with its own buffer list (per-project buffer isolation).
- [ ] The following are added to `my/window-map` (the `C-SPC` prefix keymap, keybinds R2) via `(with-eval-after-load 'init-keybinds (define-key my/window-map ...))` — plain `define-key`, not a leader binding: `s` -> `tabspaces-switch-or-create-workspace`, `c` -> `tab-bar-new-tab`, `r` -> `tab-bar-rename-tab`. (Closing a pane is `C-SPC x` = `delete-window` from the keybinds feature; no separate close-workspace bind.)
- [ ] `C-SPC s` reads a workspace name through `completing-read` (via `tabspaces-switch-or-create-workspace`) so the picker flows through foundation's `vertico`/`orderless`: it supports BOTH arrow / `C-n`,`C-p` movement AND type-to-fuzzy-filter by name; an existing name switches to that workspace, a new name creates one. `C-SPC c` creates a fresh tab (`tab-bar-new-tab`).
- [ ] The `define-key` on `my/window-map` is inside `(with-eval-after-load 'init-keybinds ...)` so `init-workspaces` loads cleanly when the `keybinds` feature is disabled (the keymap is owned there).
- [ ] `deps` = `[ ]`.

Window-prefix leaves (workspaces-owned; added to `my/window-map` / `C-SPC`):

| Key | Command | Notes |
|-----|---------|-------|
| `C-SPC s` | `tabspaces-switch-or-create-workspace` | session switcher; `completing-read`: existing switches, new creates |
| `C-SPC c` | `tab-bar-new-tab` | create a new tab |
| `C-SPC r` | `tab-bar-rename-tab` | rename current tab/workspace |
| `C-SPC x` | `delete-window` (keybinds feature) | close pane (the only close the user uses) |

**Dependencies:** none. Cross-kit: [keybinds](cavekit-keybinds.md) R2 (`my/window-map` / `C-SPC` window prefix these leaves join); [foundation](cavekit-foundation.md) R1 (the `completing-read` picker surfaces through `vertico`/`orderless`).

## Out of Scope
- The `C-SPC` window prefix and `C-hjkl` navigation themselves (see [keybinds](cavekit-keybinds.md) R2); this kit only *adds leaves* (`S`/`K`/`r`) to the existing `my/window-map`.
- The completion UI, Evil/leader infrastructure, and file manager (see [foundation](cavekit-foundation.md)); R2's picker only *consumes* the `completing-read`/`vertico` UI.
- Shell configuration itself (the `fish` shell config); R1 only points `vterm-shell` at the user's shell.
- The Nix registry/resolver mechanics (see [nix-integration](cavekit-nix-integration.md)); neither feature declares a binary (`vterm`'s C module is built with its Emacs package).

## Cross-References
- See also: [cavekit-keybinds.md](cavekit-keybinds.md) — R2 owns the `my/window-map` / `C-SPC` window prefix that R2 here extends with `S`/`K`/`r`; the `SPC '` top-level leaf added by vterm (R1).
- See also: [cavekit-foundation.md](cavekit-foundation.md) — R1 (completion) provides the `vertico`/`orderless` `completing-read` UI the workspace picker flows through (R2); R3 (evil) provides `my/leader-set` (R1).
- See also: [cavekit-nix-integration.md](cavekit-nix-integration.md) — R1 registers the `vterm`/`workspaces` features (no binaries declared).

## Validation Notes
- Checkable in-sandbox (`nix-instantiate` / eval of `features/*`, `emacs --batch`, lint, grep of the module sources): package presence in the enabled closure; each `init-<name>` loads clean and `(provide ...)`s; the mode/keybind forms are present (`vterm-shell` set, `tab-bar-mode`/`tabspaces-mode` active, the three `define-key` forms on `my/window-map` inside `(with-eval-after-load 'init-keybinds ...)`); `SPC '` -> `vterm` registered via the `my/leader-set` FUNCTION inside `(with-eval-after-load 'init-evil ...)`; vterm declares no binary.
- **F-001-class rule:** the `SPC '` leaf (R1) MUST use the FUNCTION `my/leader-set`, never the `my/leader-def` macro (undefined at the module's compile time → `invalid-function` at runtime). Window-prefix keys use plain `define-key` on the `my/window-map` defvar (owned by keybinds), guarded by `(with-eval-after-load 'init-keybinds ...)`.
- Requires a real `home-manager switch` + a GUI frame to fully verify: the **vterm C module build** (compiled with the Nix package) producing a working terminal running `fish` (R1); live `SPC '` resolution; `tabspaces` workspace switching/creation/closing with per-tab buffer isolation and the `completing-read` picker's arrow-nav + type-to-filter behavior through `vertico`/`orderless` (R2).

## Changelog
- 2026-09-16: Initial draft (vterm, workspaces). Resolved ambiguity: `vterm-shell`
  set to the user's `fish` shell; both features declare no binary (vterm's C module is
  compiled with `epkgs.vterm`; `tabspaces`/`tab-bar` are pure Elisp/built-in).
