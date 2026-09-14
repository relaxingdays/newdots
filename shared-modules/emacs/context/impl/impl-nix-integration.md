---
created: "2026-09-14"
last_edited: "2026-09-14"
domain: nix-integration
---

# Implementation Tracking: nix-integration

Build site: context/plans/build-site.md

| Task | Status | Notes |
|------|--------|-------|
| T-006 | DONE | `features/example-a.nix` (enable=true, deps=[], packages fn) and `features/example-b.nix` (enable=false, deps=["example-a"]). Schema `{ enable; deps ? []; packages = epkgs: [...]; }` documented in example-a.nix header. `<name>` = filename = feature identity. |
| T-007 | DONE | `features/default.nix`: explicit manual imports (`example-a`, `example-b`), no auto-scan. Adding a feature = create file + one import line. |
| T-008 | DONE | `features/resolve.nix`: enable filter + strict dep-closure — `throw` names feature + absent/disabled dep. Pure, unit-tested. |
| T-009 | DONE | `features/resolve.nix`: `lib.toposort` dep-ordering (cycle → `throw`), package union, ordered `enabled-features.el` text. |
| T-010 | DONE | `default.nix`: `extraPackages` = union, per-piece `mkOutOfStoreSymlink` (init.el/early-init.el/lisp/), emits `enabled-features.el` as managed file; flake/default/.cavekit/context kept out of `~/.config/emacs`. |
| T-012 | DONE | `emacs/README.md` "Live editing vs. rebuild": body edits need no rebuild, enable/deps/packages need `home-manager switch`, in-store-symlink endgame noted. |

## Validation
- Feature files: parse OK; strict eval — attrs present, `packages` is a function.
- Resolver: happy filter; missing-dep & disabled-dep throws; ordering `completion→lsp→nix-lang`; cycle throw `a -> b -> a`; package union `X Y Z`; list text `'(example-a)`.
- `default.nix`: parse OK; pure wiring evals (`ordered=[example-a]`); symlink targets exist; config root free of nix/cavekit cruft.
- Full home-manager activation not run in-sandbox (heavy + network); HM API usage matches the repo's existing pattern — verify on the real machine via `home-manager switch`.
