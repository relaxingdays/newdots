---
created: "2026-09-14"
last_edited: "2026-09-14"
---

# Cavekit Overview

## Project
Emacs config (dotfiles module `shared-modules/emacs`) — modular & scalable
structure. Nix-managed packages, modular plain-elisp feature modules, declarative
per-feature registry with dependency ordering + binary declaration. The
scaffolding (config-core + nix-integration R1–R4) is **built**; this pass adds the
first **real feature set** — note-taking + programming — plus the foundation UX
layer they share, and extends the registry schema with per-feature binaries (R5).

## Domain Index
| Domain | File | Summary | Status | Reqs |
|--------|------|---------|--------|------|
| config-core | cavekit-config-core.md | Elisp bootstrap, module loader, authoring convention, sane defaults | Built | 5 |
| nix-integration | cavekit-nix-integration.md | Per-feature registry, dep-ordered build, symlink resolution, binary resolution (R5) | R1–R4 Built · R5 DRAFT | 5 |
| devshell | cavekit-devshell.md | Standalone Nix flake devshell for cavekit tooling in the emacs dir | Done | 3 |
| foundation | cavekit-foundation.md | Shared UX: completion, editing, evil+leader, appearance, dired | DRAFT | 5 |
| programming | cavekit-programming.md | eglot, treesit, magit, devshell(envrc), lang-nix/elisp/typst | DRAFT | 7 |
| notetaking | cavekit-notetaking.md | org, org-roam, org-typst (ox-typst export) | DRAFT | 3 |

## Cross-Reference Map
| Domain A | Interacts With | Interaction Type |
|----------|---------------|-----------------|
| nix-integration | config-core | Produces the dependency-ordered enabled-features list (nix → elisp); symlinks the `emacs/` config root the loader relies on. |
| config-core | nix-integration | Consumes the ordered list at runtime; defines the `init-<feature>.el` names and config-root layout that nix-integration symlinks/gates. |
| foundation | nix-integration | Its 5 features populate the registry (R1) and declare the `ripgrep` binary (R5). |
| programming | nix-integration | Its 7 features populate the registry (R1) and declare `git`/`direnv`/`nixd`/`tinymist`/`typst` binaries (R5). |
| notetaking | nix-integration | Its 3 features populate the registry (R1); `org-typst` reuses the shared `typst` binary (R5 dedup). |
| foundation | programming | eglot completions surface through foundation/completion's `corfu`/`cape`; programming features register leader binds via foundation/evil's shared definer. |
| programming | notetaking | `lang-typst` and `org-typst` share the `typst` compiler binary (deduplicated); `tinymist` LSP is lang-typst-only. |
| foundation / programming / notetaking | config-core | Each feature is an `init-<name>.el` module the loader `require`s in dependency order. |

## Dependency Graph
- **Scaffolding tier (built):** `nix-integration` (R1–R4) + `config-core` meet at one interface — the generated ordered enabled-features list file + the `emacs/` config-root layout.
- **Schema extension:** `nix-integration` R5 (binaries) is a prerequisite for any feature that declares `binaries` (foundation/completion, all programming `lang-*`/tooling, notetaking/org-typst). Build R5 before wiring those features' binaries into `home.nix`.
- **Feature tier (this pass):** `foundation` is the base — its `completion`/`corfu` and `evil` leader-definer are consumed (softly) by `programming` and `notetaking`. Within programming, `lang-nix`/`lang-typst` depend on `eglot`+`treesit`. Within notetaking, `org-roam`/`org-typst` depend on `org`. `lang-typst` ↔ `org-typst` share Typst binaries.
- `devshell` (kit) is independent/shipped — the Nix devshell that runs cavekit tooling from this directory. (Distinct from the `devshell` *feature* in programming, which is envrc/direnv editor integration.)

## Notes
- 15 features across foundation/programming/notetaking, each a `features/<name>.nix` (`{ enable; deps ? []; packages = epkgs:…; binaries ? pkgs:… }`) + `emacs/lisp/init-<name>.el` pair, registered manually in `features/default.nix` imports.
- Editor defaults + SPC-leader keybindings mirror the user's existing nixvim config (relative line numbers, 2-space/expandtab, smartcase; `SPC ff/fg/fb/ft`, `SPC d`, `SPC p`, `;`↔`:`).
- Theme: all families installed (ef-themes, doom-themes, catppuccin, modus built-in); default **catppuccin-mocha**.
