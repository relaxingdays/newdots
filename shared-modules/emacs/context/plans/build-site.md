---
created: "2026-09-14"
last_edited: "2026-09-14"
---

# Build Site: Cavekit Scaffolding (config-core + nix-integration)

**12 tasks · 6 tiers · 2 kits** — config-core (R1–R5), nix-integration (R1–R4).
The two domains meet at one interface: the Nix-generated dependency-ordered
enabled-features **list file** plus the `emacs/` config-root layout
(`init.el`, `early-init.el`, `lisp/init-<feature>.el`).

## Tier 0 — No Dependencies (Start Here)
| Task | Title | Kit | Requirement | blockedBy | Effort |
|------|-------|-----|-------------|-----------|--------|
| T-001 | `early-init.el` startup bootstrap (no packages, GC tuning, UI-chrome only) | config-core | R1 | none | M |
| T-002 | `init.el` orchestrator scaffold + add `lisp/` to `load-path` | config-core | R1, R2 | none | M |
| T-004 | Module authoring convention doc + ≥2 empty-but-ready stub modules | config-core | R3 | none | M |
| T-005 | Sane defaults & state isolation (custom-file, backups, UTF-8) | config-core | R4 | none | M |
| T-006 | Feature file schema (`features/<name>.nix` attrset) + ≥2 feature files | nix-integration | R1 | none | M |

## Tier 1 — Depends on Tier 0
| Task | Title | Kit | Requirement | blockedBy | Effort |
|------|-------|-----|-------------|-----------|--------|
| T-007 | `features/default.nix` registry via manual imports list (no auto-scan) | nix-integration | R1 | T-006 | M |

## Tier 2 — Depends on Tier 1
| Task | Title | Kit | Requirement | blockedBy | Effort |
|------|-------|-----|-------------|-----------|--------|
| T-008 | Enabled-set filter + strict dep-closure validation (`throw` on missing/disabled dep) | nix-integration | R2 | T-007 | M |

## Tier 3 — Depends on Tier 2
| Task | Title | Kit | Requirement | blockedBy | Effort |
|------|-------|-----|-------------|-----------|--------|
| T-009 | `lib.toposort` ordering + cycle detection, union packages → `extraPackages`, emit ordered list file | nix-integration | R2 | T-008 | M |

## Tier 4 — Depends on Tier 3
| Task | Title | Kit | Requirement | blockedBy | Effort |
|------|-------|-----|-------------|-----------|--------|
| T-003 | Elisp module loader: read ordered list, `require` listed features in exact order, disabled never loaded, missing module non-fatal + clear error | config-core | R2 | T-002, T-009 | M |
| T-010 | Config resolution: per-piece `mkOutOfStoreSymlink` of `init.el`/`early-init.el`/`lisp/`, place generated list file, keep flake/default/.cavekit/context out of `~/.config/emacs`, activation resolves | nix-integration | R3 | T-009, T-001, T-002 | M |

## Tier 5 — Depends on Tier 4
| Task | Title | Kit | Requirement | blockedBy | Effort |
|------|-------|-----|-------------|-----------|--------|
| T-012 | Live-edit preserved: doc that content edits need no rebuild while graph changes need `home-manager switch`; note in-store-symlink endgame | nix-integration | R4 | T-010 | S |
| T-011 | Clean-load verification: fresh/`--batch` start, no errors, no new byte-compile/runtime warnings from own code | config-core | R5 | T-003, T-004, T-005, T-010 | S |

## Summary
| Kit | Requirements | Tasks | Task IDs |
|-----|--------------|-------|----------|
| config-core | R1–R5 (5) | 6 | T-001, T-002, T-003, T-004, T-005, T-011 |
| nix-integration | R1–R4 (4) | 6 | T-006, T-007, T-008, T-009, T-010, T-012 |
| **Total** | **9** | **12** | — |

| Tier | Tasks |
|------|-------|
| 0 | T-001, T-002, T-004, T-005, T-006 |
| 1 | T-007 |
| 2 | T-008 |
| 3 | T-009 |
| 4 | T-003, T-010 |
| 5 | T-011, T-012 |

## Coverage Matrix
Every acceptance criterion of every requirement, mapped to its task(s). 100% COVERED.

| Kit / Req | Acceptance Criterion | Task(s) |
|-----------|----------------------|---------|
| config-core R1 | AC1: `early-init.el` sets `package-enable-at-startup` to `nil` | T-001 |
| config-core R1 | AC2: raises `gc-cons-threshold` for startup, restores via startup hook | T-001 |
| config-core R1 | AC3: `early-init.el` does only pre-frame/UI-chrome tuning, loads no modules | T-001 |
| config-core R1 | AC4: `init.el` is sole entry point driving module loading | T-002 |
| config-core R2 | AC1: `lisp/` added to `load-path` | T-002 |
| config-core R2 | AC2: reads generated list, `require`s only listed `init-<feature>` | T-003 |
| config-core R2 | AC3: loads in exact list order (no reordering in elisp) | T-003 |
| config-core R2 | AC4: feature absent from list is never loaded | T-003 |
| config-core R2 | AC5: missing listed module non-fatal, clear error naming the module | T-003 |
| config-core R3 | AC1: each module a single file `init-<feature>.el` in `lisp/` | T-004 |
| config-core R3 | AC2: each module ends with `(provide 'init-<feature>)` matching filename | T-004 |
| config-core R3 | AC3: module may `(require 'init-<dep>)` at top as runtime safeguard | T-004 |
| config-core R3 | AC4: convention documented in-repo (README/header block) | T-004 |
| config-core R3 | AC5: ≥2 empty-but-ready stub modules following convention | T-004 |
| config-core R4 | AC1: `custom-file` separate path, loaded if present, never writes `init.el` | T-005 |
| config-core R4 | AC2: backup/auto-save/lockfile locations set to defined dirs | T-005 |
| config-core R4 | AC3: default coding system is UTF-8 | T-005 |
| config-core R4 | AC4: no version-controlled file dirtied by normal Emacs use | T-005 |
| config-core R5 | AC1: fresh/`--batch` start completes with no errors | T-011 |
| config-core R5 | AC2: no new byte-compile/runtime warnings from own code | T-011 |
| nix-integration R1 | AC1: `features/<name>.nix` returns `{ enable; deps ? []; packages; }` attrset | T-006 |
| nix-integration R1 | AC2: `features/default.nix` uses manual imports list, no auto-scan | T-007 |
| nix-integration R1 | AC3: adding a feature = two edits only (create file + add to imports) | T-007 |
| nix-integration R1 | AC4: feature not in imports list absent even if file exists | T-007 |
| nix-integration R1 | AC5: `<name>` is identity for `deps` and elisp `init-<name>` | T-006 |
| nix-integration R2 | AC1: enabled set is exactly features with `enable == true` | T-008 |
| nix-integration R2 | AC2: strict validation `throw`s naming feature + missing/disabled dep | T-008 |
| nix-integration R2 | AC3: enabled features topologically sorted via `lib.toposort` | T-009 |
| nix-integration R2 | AC4: dependency cycle fails the build with clear error | T-009 |
| nix-integration R2 | AC5: union of enabled `packages` → `extraPackages`; nothing from disabled | T-009 |
| nix-integration R2 | AC6: ordered list emitted to file; order matches toposort | T-009 |
| nix-integration R3 | AC1: `init.el`/`early-init.el`/`lisp/` symlinked via `mkOutOfStoreSymlink` | T-010 |
| nix-integration R3 | AC2: generated list placed as managed file where `init.el` reads it | T-010 |
| nix-integration R3 | AC3: after activation `~/.config/emacs` resolves and Emacs loads | T-010 |
| nix-integration R3 | AC4: flake.nix/default.nix/.cavekit/context absent from `~/.config/emacs` | T-010 |
| nix-integration R4 | AC1: editing existing `lisp/`/`init.el`/`early-init.el` needs no `switch` | T-012 |
| nix-integration R4 | AC2: toggling enable/deps/packages needs `switch`, documented as expected | T-012 |
| nix-integration R4 | AC3: future direction noted — in-store-symlink endgame (not implemented) | T-012 |

## Dependency Graph
Arrows point from dependency → dependent. Same-depth nodes with no edge between
them run in parallel.

```mermaid
graph LR
    T-001
    T-002
    T-004
    T-005
    T-006 --> T-007
    T-007 --> T-008
    T-008 --> T-009
    T-002 --> T-003
    T-009 --> T-003
    T-009 --> T-010
    T-001 --> T-010
    T-002 --> T-010
    T-010 --> T-012
    T-003 --> T-011
    T-004 --> T-011
    T-005 --> T-011
    T-010 --> T-011
```
