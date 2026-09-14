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
| T-007 | PENDING | Tier 1 — `features/default.nix` manual imports list (blocked by T-006). |
| T-008 | PENDING | Tier 2 — enabled filter + strict dep-closure `throw` (blocked by T-007). |
| T-009 | PENDING | Tier 3 — `lib.toposort` + cycle detection + union packages + emit list (blocked by T-008). |
| T-010 | PENDING | Tier 4 — per-piece symlinks + place generated list (blocked by T-009, T-001, T-002). |
| T-012 | PENDING | Tier 5 — live-edit doc (blocked by T-010). |

## Validation (wave 1)
- `nix-instantiate --parse` on both feature files: OK.
- Strict eval: attrs present, `packages` is a function, deps/enable correct.
