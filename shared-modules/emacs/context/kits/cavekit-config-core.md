---
created: "2026-09-14"
last_edited: "2026-09-14"
complexity: medium
---

# Cavekit: config-core

## Scope
The elisp foundation for the Emacs config: startup bootstrap, the module-loading
mechanism, the module authoring convention, and sane baseline defaults. This
domain is **scaffolding only** — it defines *how* feature modules are structured
and loaded, not the modules themselves. No feature packages, no editor behavior.

The `emacs/` subdirectory of this module is the config root: `early-init.el`,
`init.el`, and `lisp/` live here. This is the directory that
[nix-integration](cavekit-nix-integration.md) symlinks to `~/.config/emacs`.

## Requirements

### R1: Startup bootstrap
**Description:** An `early-init.el` handles pre-package/pre-GUI startup concerns,
and an `init.el` is the single orchestrator entry point that drives all loading.
**Acceptance Criteria:**
- [ ] `early-init.el` sets `package-enable-at-startup` to `nil` (Nix owns packages; the built-in `package.el` must not initialize).
- [ ] `early-init.el` raises `gc-cons-threshold` for the duration of startup and restores it to a sane steady-state value afterward (e.g. via a startup hook).
- [ ] `early-init.el` performs only pre-frame/UI-chrome tuning; it does not load feature modules.
- [ ] `init.el` is the sole entry point that drives module loading (R2); no other file is loaded by Emacs at startup except `early-init.el` and the generated list file.
**Dependencies:** none

### R2: Module loader
**Description:** The loader adds `lisp/` to `load-path` and loads feature modules
strictly according to a Nix-generated, dependency-ordered enabled-features list.
Ordering is authoritative from Nix — the loader performs no sorting.
**Acceptance Criteria:**
- [ ] `lisp/` is added to `load-path`.
- [ ] `init.el` reads the Nix-generated enabled-features list (see [nix-integration](cavekit-nix-integration.md) R2/R3) and `require`s only `init-<feature>` modules named in it.
- [ ] Modules are loaded in the exact order given by the list (no reordering/sorting in elisp).
- [ ] A feature that is not in the list has its module never loaded (verifiable: a disabled feature's module code does not execute).
- [ ] Behavior when a listed module file is missing is defined and non-fatal to unrelated modules (a clear error/warning is surfaced; startup does not abort silently). — *human-review: "clear" is subjective; verify the message names the missing module.*
**Dependencies:** nix-integration R2 (ordered list), nix-integration R3 (list file location)

### R3: Module authoring convention
**Description:** A documented, uniform convention for feature modules so the config
scales: single-purpose files, predictable names, explicit provides.
**Acceptance Criteria:**
- [ ] Each feature module is a single file named `init-<feature>.el` in `lisp/`.
- [ ] Each module ends with `(provide 'init-<feature>)` matching its filename.
- [ ] A module may `(require 'init-<dep>)` at its top as a runtime safeguard, but load ordering is still guaranteed upstream by Nix (R2).
- [ ] The convention is documented in-repo (README or a header comment block a new author can follow without external context).
- [ ] At least 2 empty-but-ready stub modules exist that follow the convention exactly (they load cleanly and provide their symbol, with no feature behavior).
**Dependencies:** none

### R4: Sane defaults & state isolation
**Description:** Baseline defaults that keep the config dir and version-controlled
files clean, without making any feature/editor-behavior choices.
**Acceptance Criteria:**
- [ ] `custom-file` is set to a separate path (not `init.el`) and that file is loaded if present; `customize`/`Custom` never writes into `init.el`.
- [ ] Backup, auto-save, and lockfile locations are set to defined directories (config dir is not littered with `~`/`#`/`.#` files).
- [ ] Default coding system is UTF-8.
- [ ] No version-controlled file in the repo is dirtied by normal Emacs use (custom writes land in the isolated `custom-file`).
**Dependencies:** none

### R5: Clean load
**Description:** The config loads on a fresh Emacs with no errors.
**Acceptance Criteria:**
- [ ] Starting Emacs fresh (or `emacs --batch -l <init.el>`) completes with no errors raised by this config.
- [ ] No new byte-compile/runtime warnings are emitted by this config's own code.
**Dependencies:** R1, R2, R3, R4

## Out of Scope
- Any real feature package or its configuration (completion, LSP, languages, themes, org, keybinding content).
- Editor-behavior/opinion choices beyond the neutral defaults in R4.
- Package installation itself (Nix-managed — see nix-integration).

## Cross-References
- See also: [cavekit-nix-integration.md](cavekit-nix-integration.md) — produces the dependency-ordered enabled-features list the loader (R2) consumes, and symlinks the `emacs/` config root so `init.el`/`early-init.el` resolve.

## Changelog
- 2026-09-14: Initial draft.
