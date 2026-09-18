---
created: "2026-09-14"
last_edited: "2026-09-15"
---

# Implementation Overview

## Domain Status
| Domain | Tasks Done | Tasks Total | Status | Build site |
|--------|-----------|-------------|--------|-----------|
| devshell | 2 | 2 | Done | build-site.md |
| config-core | 6 | 6 | Done | build-site.md |
| nix-integration (R1–R4) | 6 | 6 | Done | build-site.md |
| nix-integration (R5 binaries) | 2 | 2 | Done | build-site-features.md (T-001, T-018) |
| foundation | 6 | 6 | Done | build-site-features.md |
| programming | 7 | 7 | Done | build-site-features.md |
| notetaking | 3 | 3 | Done | build-site-features.md |
| keybinds | 11 | 11 | Done | build-site-keybinds.md |
| writing | 4 | 4 | Done | build-site-enhancements.md |
| polish | 5 | 5 | Done | build-site-enhancements.md |
| tooling | 2 | 2 | Done | build-site-enhancements.md |
| ui-presentation | 1 | 1 | Done | build-site-ui.md |
| visuals | 5 | 5 | Done | build-site-visuals.md (typography, org-modern + ui/org/vterm tweaks) |
| browsing | 3 | 3 | Done | build-site-browsing.md (browsing feature + org web templates + evil eww) |

## Notes
- build-site-features.md: 18/18 tasks complete. 15 feature modules
  (`features/<name>.nix` + `emacs/lisp/init-<name>.el`) + R5 binary resolution.
- Sandbox-verified: Nix parse (all), resolver toposort + package union + binary
  dedup (single typst), clean core `emacs --batch` load, package-free lint of all
  15 feature modules (parens/lexical-binding/provide).
- Full verification (LSP sessions, PATH binaries, GUI posframe, PDF export, live
  preview, theme flash) requires `home-manager switch` on the real machine — see
  per-domain impl files' "Deferred" notes.
