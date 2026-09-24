---
created: "2026-09-16"
last_edited: "2026-09-16"
complexity: medium
---

# Cavekit: writing

## Scope
Prose- and document-authoring capabilities layered on top of the shared editor:
PDF viewing (for compiled Typst/Org output), spell-checking in prose buffers,
distraction-free focused writing, and snippet/template expansion. These extend the
[foundation](cavekit-foundation.md) UX layer and dovetail with
[programming](cavekit-programming.md)'s `lang-typst` and [notetaking](cavekit-notetaking.md)
(prose and compiled documents live in `typst-ts-mode`/`org-mode`).

This is a **personal** config where the concrete package/key/command mapping IS the
deliverable, so this kit names specific packages, keys, and commands by design; the
requirement tables are acceptance data.

Target: Emacs 30.2, **GUI-only**, Evil + `general.el`, Nix-managed (emacs-overlay
`epkgs`). Each requirement is one feature delivered as a `features/<name>.nix`
(`{ enable = true; deps ? [ ]; packages = epkgs: [ ... ]; binaries ? pkgs: [ ... ]; }`)
+ `emacs/lisp/init-<name>.el` (ending in `(provide 'init-<name>)`), registered
manually in `features/default.nix` (see [nix-integration](cavekit-nix-integration.md)
R1). Non-Emacs binaries/fonts are declared via the `binaries` field and resolved by
[nix-integration](cavekit-nix-integration.md) R5.

Leader keys are registered by each feature via the compile-safe **function**
`my/leader-set` (`SPC` leader) inside `(with-eval-after-load 'init-evil ...)`,
NEVER the `*-def` macros (the F-001 rule — see Validation Notes). Toggle leaves join
the existing `+toggle` group owned by [keybinds](cavekit-keybinds.md) R1.

## Requirements

### R1: pdf-tools
**Description:** `pdf-tools` as the viewer for PDF files so compiled Typst/Org output
(and any `.pdf`) opens in a rendered `pdf-view-mode` with sane display defaults. The
`epdfinfo` server ships **with** the Nix `pdf-tools` package, so no separate binary
is declared.
**Acceptance Criteria:**
- [ ] `features/pdf-tools.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ epkgs.pdf-tools ]; }` and is added to the `features/default.nix` imports list (nix-integration R1).
- [ ] `init-pdf-tools` loads without error and `(provide 'init-pdf-tools)`.
- [ ] Installation is wired (`pdf-tools-install` or `pdf-loader-install`) so opening a `.pdf` activates `pdf-view-mode` (not `doc-view-mode` or fundamental).
- [ ] Opening a `.pdf` (including compiled Typst/Org output) auto-selects `pdf-view-mode` via `auto-mode-alist`/`magic-mode-alist`; no leader key is required to view (auto-open).
- [ ] Sane display defaults are applied: initial fit is fit-page (`pdf-view-display-size` / `pdf-view-fit-page-to-window` behavior) — midnight-mode tinting MAY be enabled but is optional.
- [ ] Declares **no** binary: `epdfinfo` is provided by the Nix `pdf-tools` package; the `binaries` field is omitted/empty.
- [ ] `deps` = `[ ]`.
**Dependencies:** none. Cross-kit: [programming](cavekit-programming.md) R7 (lang-typst) and [notetaking](cavekit-notetaking.md) R3 (org-typst) produce the compiled PDFs this views.

### R2: jinx
**Description:** `jinx` spell-checking, enabled in prose buffers, with a toggle under
the `+toggle` leader group. `jinx` shells out to `enchant`, which needs an installed
en_US dictionary.
**Acceptance Criteria:**
- [ ] `features/jinx.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ epkgs.jinx ]; binaries = pkgs: [ pkgs.enchant pkgs.hunspellDicts.en_US ]; }` and is added to the imports list (nix-integration R1).
- [ ] `init-jinx` loads without error and `(provide 'init-jinx)`.
- [ ] `jinx-mode` is enabled in prose buffers via hooks on `text-mode`, `org-mode`, and `typst-ts-mode`.
- [ ] `SPC t s` toggles `jinx-mode`, self-registered by this feature via `my/leader-set` inside `(with-eval-after-load 'init-evil ...)` under the existing `+toggle` group (keybinds R1); registration is compile-safe (F-001 rule) and the module loads cleanly when `evil` is disabled.
- [ ] `jinx-correct` remains on its default binding `M-$` (this feature does not rebind it).
- [ ] Declares the `enchant` binary and an en_US dictionary via the `binaries` field (nix-integration R5); after activation `enchant`/`enchant-2` is on `PATH` and an en_US dictionary is discoverable.
- [ ] `deps` = `[ ]`.

Toggle leaf (`SPC t`, jinx-owned; joins the `+toggle` group):

| Key | Command |
|-----|---------|
| `SPC t s` | `jinx-mode` |

**Dependencies:** none. Cross-kit: [keybinds](cavekit-keybinds.md) R1 (`+toggle` group label, `SPC t s` leaf); [programming](cavekit-programming.md) R7 (`typst-ts-mode` buffers) and [notetaking](cavekit-notetaking.md) R1 (`org-mode` buffers); [nix-integration](cavekit-nix-integration.md) R5 (`enchant` + dictionary binaries).

### R3: olivetti
**Description:** `olivetti` focused-writing mode (a centered, narrowed body column),
with a toggle under the `+toggle` leader group.
**Acceptance Criteria:**
- [ ] `features/olivetti.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ epkgs.olivetti ]; }` and is added to the imports list (nix-integration R1).
- [ ] `init-olivetti` loads without error and `(provide 'init-olivetti)`.
- [ ] `olivetti-body-width` is configured to a centered fixed column (~100).
- [ ] `SPC t z` toggles `olivetti-mode`, self-registered by this feature via `my/leader-set` inside `(with-eval-after-load 'init-evil ...)` under the existing `+toggle` group (keybinds R1); registration is compile-safe (F-001 rule) and the module loads cleanly when `evil` is disabled.
- [ ] `deps` = `[ ]`.

Toggle leaf (`SPC t`, olivetti-owned; joins the `+toggle` group):

| Key | Command |
|-----|---------|
| `SPC t z` | `olivetti-mode` |

**Dependencies:** none. Cross-kit: [keybinds](cavekit-keybinds.md) R1 (`+toggle` group label, `SPC t z` leaf).

### R4: tempel
**Description:** `tempel` template/snippet expansion, wired to flow through
foundation's `corfu`/`cape` in-buffer completion so templates surface as completion
candidates. `tempel-collection` may be installed for a starter template set.
**Acceptance Criteria:**
- [ ] `features/tempel.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ epkgs.tempel epkgs.tempel-collection ]; }` (both included — `tempel-collection` provides a starter template set) and is added to the imports list (nix-integration R1).
- [ ] `init-tempel` loads without error and `(provide 'init-tempel)`.
- [ ] `tempel-complete` is added to `completion-at-point-functions` so templates surface through foundation's `corfu`/`cape` stack (foundation R1); no separate template completion UI.
- [ ] Template insertion/expansion is available (`tempel-expand` and/or `tempel-insert`).
- [ ] `tempel-path` is set to a template file under the Emacs config/state dir (resolved: a `templates.eld` under the Emacs config root — see Changelog for the ambiguity resolution), so user templates load without a missing-file error.
- [ ] `deps` = `[ ]`.
**Dependencies:** none. Cross-kit: [foundation](cavekit-foundation.md) R1 (templates surface through the `corfu`/`cape` capf stack).

## Out of Scope
- The completion UI, Evil/leader infrastructure, themes, and file manager (see [foundation](cavekit-foundation.md)); this kit only *consumes* the capf stack (R4) and the `+toggle` leader group.
- Typst/Org as editing/export capabilities — Typst LSP/preview lives in [programming](cavekit-programming.md) R7 and Org export in [notetaking](cavekit-notetaking.md); this kit only *views* their compiled PDFs (R1) and spell-checks their buffers (R2).
- The `+toggle` group label and the leader-key infrastructure itself (see [keybinds](cavekit-keybinds.md) R1 and [foundation](cavekit-foundation.md) R3); this kit only *adds leaves* to the existing group.
- The Nix registry/resolver mechanics and the `binaries` schema itself (see [nix-integration](cavekit-nix-integration.md)); this kit only *declares* the binaries/dictionary it needs.

## Cross-References
- See also: [cavekit-foundation.md](cavekit-foundation.md) — R1 (completion) is the `corfu`/`cape` capf stack `tempel` (R4) feeds into; R3 (evil) provides the `my/leader-set` function the toggles use.
- See also: [cavekit-keybinds.md](cavekit-keybinds.md) — R1 owns the `+toggle` group label; this kit registers `SPC t s` (jinx) and `SPC t z` (olivetti) as leaves in that group.
- See also: [cavekit-programming.md](cavekit-programming.md) — R7 (lang-typst) produces compiled PDFs viewed by R1 and `typst-ts-mode` buffers spell-checked by R2.
- See also: [cavekit-notetaking.md](cavekit-notetaking.md) — R1 (org) buffers are spell-checked by R2; R3 (org-typst) produces PDFs viewed by R1.
- See also: [cavekit-nix-integration.md](cavekit-nix-integration.md) — R1 registers these features; R5 resolves the `enchant` + en_US dictionary binaries declared by R2.

## Validation Notes
- Checkable in-sandbox (`nix-instantiate` / eval of `features/*`, `emacs --batch`, lint, grep of the module sources): package presence in the enabled closure; each `init-<name>` loads clean and `(provide ...)`s; the mode/hook/capf forms are present (`pdf-tools-install`/`pdf-loader-install`, the `text-mode`/`org-mode`/`typst-ts-mode` jinx hooks, `olivetti-body-width`, `tempel-complete` on `completion-at-point-functions`, `tempel-path` set); toggle leaves are registered via the `my/leader-set` FUNCTION inside `(with-eval-after-load 'init-evil ...)`; `binaries` declared where required.
- **F-001-class rule:** leaf registration MUST use the FUNCTION `my/leader-set`, never the `my/leader-def` macro. At a feature module's compile time the runtime-created macro is undefined, so a macro call would native/byte-compile to a plain call and fail with `invalid-function` at runtime; the function is safe because `general-define-key` autoloads when the module's own file is compiled.
- Requires a real `home-manager switch` + a GUI frame to fully verify: the `epdfinfo` server (built with the Nix `pdf-tools` package) rendering a real PDF in `pdf-view-mode` (R1); **enchant dictionary discovery on Nix** — the en_US dictionary may need an env/config nudge (e.g. `DICPATH`/enchant ordering) so `jinx`/`enchant` actually find it — flag verify-at-switch (R2); live `SPC t s`/`SPC t z` toggle resolution and which-key display; `olivetti-mode` centering in a real frame (R3); template candidates surfacing through `corfu` (R4).

## Changelog
- 2026-09-16: Initial draft (pdf-tools, jinx, olivetti, tempel). Resolved ambiguities:
  `tempel-path` points at a `templates.eld` under the Emacs config root (config dir,
  not state dir, so it is live-editable per nix-integration R4); jinx dictionary
  declared as `pkgs.hunspellDicts.en_US` alongside `pkgs.enchant` (enchant reads
  hunspell dictionaries) — dictionary discovery flagged verify-at-switch.
