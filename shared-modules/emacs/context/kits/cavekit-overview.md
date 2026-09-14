---
created: "2026-09-14"
last_edited: "2026-09-14"
---

# Cavekit Overview

## Project
Emacs config (dotfiles module `shared-modules/emacs`) — modular & scalable
structure. Nix-managed packages, modular plain-elisp feature modules, declarative
per-feature registry with dependency ordering. This pass is **scaffolding only**.

## Domain Index
| Domain | File | Summary | Status | Reqs |
|--------|------|---------|--------|------|
| config-core | cavekit-config-core.md | Elisp bootstrap, module loader, authoring convention, sane defaults | DRAFT | 5 |
| nix-integration | cavekit-nix-integration.md | Per-feature registry, dep-ordered build mechanism, symlink resolution | DRAFT | 4 |
| devshell | cavekit-devshell.md | Standalone Nix flake devshell for cavekit tooling in the emacs dir | Done | 3 |

## Cross-Reference Map
| Domain A | Interacts With | Interaction Type |
|----------|---------------|-----------------|
| nix-integration | config-core | Produces the dependency-ordered enabled-features list (nix → elisp); symlinks the `emacs/` config root that config-core's loader relies on. |
| config-core | nix-integration | Consumes the ordered list at runtime; defines the `init-<feature>.el` names and config-root layout that nix-integration symlinks/gates. |

## Dependency Graph
- `nix-integration` and `config-core` build in parallel and meet at one interface: the **generated ordered enabled-features list file** plus the **`emacs/` config-root layout**.
- At runtime, `config-core`'s loader depends on `nix-integration` having emitted the list and symlinked the config root.
- `devshell` is independent (already shipped) — it provides the Nix devshell that runs cavekit tooling from this directory.

## Notes
- Scaffolding only: no real feature packages, LSP, languages, themes, org, or completion behavior. Those are deferred to future kits, each of which becomes a `features/<name>.nix` + `lisp/init-<name>.el` pair, registered manually in `features/default.nix`'s imports list.
