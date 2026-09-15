---
created: "2026-09-14"
last_edited: "2026-09-15"
---

# Plan Overview

## Build Sites
| Site | File | Tasks | Done | Status |
|------|------|-------|------|--------|
| Scaffolding (config-core + nix-integration R1–R4) | build-site.md | 12 | 12 | Done |
| Features (foundation + programming + notetaking + nix-integration R5) | build-site-features.md | 18 | 18 | Done |
| Keybinds (SPC taxonomy + C-SPC window prefix + `,` localleader) | build-site-keybinds.md | 11 | 11 | Done |

All three sites complete. build-site-keybinds.md: 11/11 tasks, 44/44 criteria. Sandbox-verified (nix parse + resolver toposort, all modules lint clean, init-keybinds batch-load: C-SPC prefix / C-h windmove / F1 help). Live keybinding, which-key labels, windmove/C-SPC splits, and localleader-in-mode-maps require `home-manager switch` + a GUI frame — but these are out-of-store-symlinked `lisp/` edits, so just restart Emacs (no rebuild). Run `/ck:check` for gap analysis + peer review.
