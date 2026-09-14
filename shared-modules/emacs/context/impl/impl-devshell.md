---
created: "2026-09-14"
last_edited: "2026-09-14"
domain: devshell
---

# Impl: Cavekit Devshell

## Built
- `flake.nix` — standalone subflake, own `nixpkgs` input (unstable), `devShells.default` with `nodejs_22`, `git`, `gh`. Systems: darwin + linux, both arches.
- `flake.lock` — pins nixpkgs-unstable to `02f5696b` (2026-09-13). `nodejs_22` = 22.23.2.

## Bin package (not source build)
- `pkgs.nodejs_22` is the prebuilt binary package. Its store path `7m0kpwlabjhxzznjwlk56zh91l1y2p5k-nodejs-22.23.2` is present on cache.nixos.org — `nix develop` substitutes it, no compile.
- The 2-min source compile seen during dev was a sandbox artifact: sandbox SSL blocks cache.nixos.org, so nix fell back to building. Does not happen on a normal network.

## Usage (run cavekit through the shell)
```bash
nix develop /Users/day/dotfiles/shared-modules/emacs --command \
  node "/Users/day/.claude/plugins/cache/cavekit-marketplace/ck/3.0.0/scripts/cavekit-tools.cjs" <cmd>
```
Or `cd` into the dir and `nix develop`, then run cavekit normally.

## Isolation
- Subflake resolves as `git+file:///Users/day/dotfiles?dir=shared-modules/emacs`.
- Main flake at `/Users/day/dotfiles/flake.nix` NOT touched — no input added, no output wired.

## Notes
- Sandbox network throws self-signed SSL cert warnings hitting github API; nix falls back to cached/locked nixpkgs. Lock file makes this deterministic.
