---
created: "2026-09-14"
last_edited: "2026-09-14"
domain: devshell
---

# Kit: Cavekit Devshell

Standalone Nix flake providing a dev environment for running Cavekit tooling
inside `shared-modules/emacs/`, isolated from the main dotfiles flake.

## Context
- The main dotfiles flake lives at `/Users/day/dotfiles/flake.nix`.
- Cavekit scripts require `node` on PATH. `node` is NOT installed system-wide.
- Constraint: do not add cavekit/node dependencies to the main dotfiles flake.

## Requirements

### R1 — Standalone flake
`flake.nix` exists in the emacs module dir with its own `nixpkgs` input.
- **AC1:** `nix flake metadata` in the emacs dir succeeds.
- **AC2:** No edit is made to `/Users/day/dotfiles/flake.nix` or any main-flake module.

### R2 — Devshell provides Cavekit runtime
`devShells.<system>.default` provides the tools Cavekit needs.
- **AC1:** `nix develop --command node --version` prints a Node 20+ version.
- **AC2:** Shell also provides `git` and `gh`.
- **AC3:** Works on `aarch64-darwin`.

### R3 — Usable non-interactively
The agent can run cavekit scripts through the shell without entering it.
- **AC1:** `nix develop <emacs-dir> --command node <cavekit-tools.cjs> init` runs node successfully.

## Out of Scope
- Adding the flake as an input to the main dotfiles flake.
- Packaging cavekit itself (scripts run from the plugin cache).
- `codex` (already on system PATH).
