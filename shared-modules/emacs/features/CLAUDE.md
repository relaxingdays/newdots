# Feature registry (Nix)

Declarative per-feature package + dependency registry, consumed by ../default.nix.

Implements:
- cavekit-nix-integration.md R1 (per-feature registry, manual imports), R2 (filter/validate/toposort/emit), R3 (config resolution via ../default.nix)

Build tasks: T-006, T-007, T-008, T-009 (build-site.md)

Layout: `<name>.nix` = one feature (`{ enable; deps ? []; packages; }`); `default.nix` = manual imports list; `resolve.nix` = pure resolver (filter, strict dep validation, `lib.toposort`, package union, ordered list text). `<name>` matches ../emacs/lisp/init-<name>.el.
