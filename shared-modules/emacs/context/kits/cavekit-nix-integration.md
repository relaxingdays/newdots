---
created: "2026-09-14"
last_edited: "2026-09-14"
complexity: medium
---

# Cavekit: nix-integration

## Scope
The Nix wiring that makes the config declarative and resolvable: a per-feature
declarative registry, the build-time mechanism that assembles packages and the
dependency-ordered load list, and the config resolution (symlinks) so Emacs finds
the config. Packages are Nix-managed; feature toggling is declarative.

## Requirements

### R1: Feature registry (per-feature files, manual imports)
**Description:** Each feature is declared in its own file under `features/`, and
`features/default.nix` assembles them via an **explicit, manual imports list** —
each feature is registered by name. No directory auto-scan.
**Acceptance Criteria:**
- [ ] Each feature is a file `features/<name>.nix` returning an attrset of the form `{ enable = <bool>; deps ? [ <feature-name-string> ... ]; packages = epkgs: [ <emacs packages> ]; }` (`deps` defaults to empty).
- [ ] `features/default.nix` builds the registry from a manual imports list that names each feature explicitly (imports each `features/<name>.nix` by name); it does **not** auto-scan the directory.
- [ ] Adding a feature requires two edits and only those: create `features/<name>.nix`, and add `<name>` to the imports list in `features/default.nix`.
- [ ] A feature not present in the imports list is absent from the registry even if its file exists on disk.
- [ ] A feature's `<name>` is the identity used by `deps` and by the elisp module name `init-<name>`.
**Dependencies:** none

### R2: Build mechanism (enable, validate, order, assemble)
**Description:** `default.nix` computes the enabled set, validates the dependency
closure strictly, topologically orders it, unions packages, and emits the ordered
list for the elisp loader.
**Acceptance Criteria:**
- [ ] The enabled set is exactly the features with `enable == true`.
- [ ] **Strict dependency validation:** if an enabled feature lists a `dep` that is disabled or absent from the registry, the build `throw`s an error naming both the feature and the missing dependency (no silent auto-enable).
- [ ] Enabled features are topologically sorted by `deps` (using `lib.toposort`) so every dependency precedes its dependents.
- [ ] A dependency **cycle** fails the build with a clear error (falls out of `lib.toposort`).
- [ ] The union of all enabled features' `packages` is supplied to `programs.emacs.extraPackages` (and nothing from disabled features).
- [ ] The dependency-ordered list of enabled feature names is emitted to a file the elisp loader reads (see R3); the order in that file matches the toposort.
**Dependencies:** R1

### R3: Config resolution (symlinks + generated list)
**Description:** `~/.config/emacs` must resolve so Emacs finds `init.el` and
`early-init.el`, while keeping Nix/tooling files out of the config dir. The
generated enabled-features list must live where the loader can read it.
**Acceptance Criteria:**
- [ ] The config pieces `init.el`, `early-init.el`, and `lisp/` are symlinked out-of-store via `mkOutOfStoreSymlink` (so they are live-editable), pointing at the `emacs/` config root of this module.
- [ ] The Nix-generated ordered enabled-features list (R2) is placed as a managed file where `init.el` reads it (a whole-directory out-of-store symlink cannot host a generated file, so resolution is per-piece).
- [ ] After activation, `~/.config/emacs/init.el` and `~/.config/emacs/early-init.el` resolve to this module's files and Emacs loads them (no "Cannot open load file").
- [ ] `flake.nix`, `default.nix`, `.cavekit/`, and `context/` do **not** appear under `~/.config/emacs`.
**Dependencies:** R2, config-core R1 (file names/locations), config-core R2 (loader consumes the list)

### R4: Live-edit preserved
**Description:** Day-to-day config editing does not require a rebuild; only
changing the feature graph does.
**Acceptance Criteria:**
- [ ] Editing the contents of an existing `lisp/init-<feature>.el`, `init.el`, or `early-init.el` takes effect on next Emacs start with **no** `home-manager switch`.
- [ ] Toggling a feature's `enable`, changing its `deps`, or changing its `packages` requires `home-manager switch` (it is a package/graph change) — and this is documented as expected.
- [ ] Future direction noted (not implemented): endgame is to switch to a fully in-store symlink with home-manager owning `~/.config/emacs`.
**Dependencies:** R3

### R5: Non-Emacs binary declaration & resolution
**Description:** The feature schema gains an **optional** `binaries` field so a
feature can declare the non-Emacs binaries it needs (LSP servers, CLI tools). The
resolver collects `binaries` across the **same enabled + dependency-closure set**
used for `packages` into one deduplicated result the module exposes for
`home.packages`. This lets features that shell out (grep, git, LSP servers, typst)
declare their runtime tools declaratively, right next to their Emacs packages.
**Acceptance Criteria:**
- [ ] A feature file may include an optional `binaries = pkgs: [ <nixpkgs packages> ]` field; when omitted it defaults to the empty list (equivalent to `pkgs: [ ]`).
- [ ] Only enabled features (the identical enabled+dep-closure set used for `packages` in R2) contribute binaries; disabled features contribute nothing.
- [ ] A feature that declares no `binaries` contributes nothing to the resolved result (adding such a feature does not change the output).
- [ ] The resolver exposes a single combined result (e.g. `resolved.binaries`) that is either a function `pkgs: [ ... ]` or an already-resolved list, consistent with how `packages` is exposed in R2.
- [ ] The combined result is **deduplicated** (a binary declared by two enabled features appears once).
- [ ] The exposed result is suitable for `home.packages` in `home.nix` (adding it makes the declared binaries available on `PATH` after activation).
**Dependencies:** R1, R2

## Out of Scope
- Real feature packages and the *contents* of any `init-<feature>.el` (that is config-core's convention plus later feature kits).
- *Which* specific binaries each feature needs — those are declared by the feature kits (foundation, programming, note-taking); this kit only defines the schema field and resolution.
- Emacs behavior/defaults (see config-core R4).
- Implementing the in-store-symlink endgame.

## Cross-References
- See also: [cavekit-config-core.md](cavekit-config-core.md) — its loader (R2) consumes the ordered list emitted here (R2/R3); the `emacs/` subdir is the shared config root.
- See also: [cavekit-foundation.md](cavekit-foundation.md), [cavekit-programming.md](cavekit-programming.md), [cavekit-notetaking.md](cavekit-notetaking.md) — feature kits that populate the registry (R1) and declare `binaries` (R5) resolved here.

## Changelog
- 2026-09-14: Initial draft.
- 2026-09-14: Added R5 (optional `binaries` schema field + deduplicated enabled-only resolution for `home.packages`); added cross-references to the feature kits (foundation, programming, note-taking).
