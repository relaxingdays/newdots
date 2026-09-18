---
created: "2026-09-14"
last_edited: "2026-09-16"
---

# Plan Overview

## Build Sites
| Site | File | Tasks | Done | Status |
|------|------|-------|------|--------|
| Scaffolding (config-core + nix-integration R1–R4) | build-site.md | 12 | 12 | Done |
| Features (foundation + programming + notetaking + nix-integration R5) | build-site-features.md | 18 | 18 | Done |
| Keybinds (SPC taxonomy + C-SPC window prefix + `,` localleader) | build-site-keybinds.md | 11 | 11 | Done |
| Enhancements (writing + polish + tooling) | build-site-enhancements.md | 11 | 11 | Done |
| UI presentation (display-buffer rules) | build-site-ui.md | 1 | 1 | Done |
| Visuals refinements (typography, org-modern, capture pane, latency, vterm) | build-site-visuals.md | 5 | 5 | Done |
| org-capture pane cleanup (ship) | build-site-capture-cleanup.md | 1 | 1 | Done |
| Browsing (eww-only: Kagi, SPC ", link-hint, evil, capture-from-page) | build-site-browsing.md | 3 | 3 | Done |

Browsing site complete (2026-09-16): 3/3 Tier-0 tasks, 19/19 criteria — T-001 `browsing` feature (features/browsing.nix `link-hint` + init-browsing.el: eww/Kagi/`SPC "`/link-hint/capture-from-page + registry import; R1/R2/R4/R5), T-002 org web capture templates `wl`/`wq` + `ol-eww` store-link in init-org.el (R4), T-003 `eww` in `evil-collection-mode-list` (R3). eww-only (no xwidget/adblock). Sandbox-verified (nix parse, resolver enabled+ordered, `browsing.packages`→`link-hint`, lint clean). eww/Kagi/link-hint/capture flow pending `home-manager switch` + GUI (out-of-store symlink → restart Emacs, no rebuild). Codex tier gate skipped — installed `codex` CLI incompatible with plugin review script (`--approval-mode` removed). Run `/ck:check` for gap analysis. All prior sites complete. build-site-capture-cleanup.md (ship): capture child-frame torn down on finalize (ui-presentation R2). build-site-visuals.md: 5/5, 22/22 criteria. New features typography (JetBrains Mono) + org-modern (+variable-pitch); tweaks to ui-popups (capture pane polish), org (idle-preload), vterm (`:commands`). Sandbox-verified (nix parse, resolver+binaries, lint, batch-loads). Font/org-modern/pane rendering pending `home-manager switch` + GUI. Run `/ck:check` for gap analysis + peer review. build-site-ui.md: 1/1, 18/18 criteria. One `ui-popups` feature (zero packages) routing transient buffers via `display-buffer-alist` (capture child-frame, help side window, magit full-frame, vterm same-window, bottom popups). Sandbox-verified (nix parse, resolver, lint, batch-load). GUI placement pending `home-manager switch` + GUI. Run `/ck:check` for gap analysis + peer review. build-site-enhancements.md: 11/11 tasks, 64/64 criteria. 10 new features (pdf-tools, jinx, olivetti, tempel, nerd-icons, helpful, vundo, completion-extras, vterm, workspaces) + evil org/agenda tweak → 26 features total. Sandbox-verified (nix parse, resolver toposort+dedup, all modules lint clean). Runtime (PDF/dict/Nerd Font/vterm/live keybinds) pending `home-manager switch` + GUI. Run `/ck:check` for gap analysis + peer review. build-site-keybinds.md: 11/11 tasks, 44/44 criteria. Sandbox-verified (nix parse + resolver toposort, all modules lint clean, init-keybinds batch-load: C-SPC prefix / C-h windmove / F1 help). Live keybinding, which-key labels, windmove/C-SPC splits, and localleader-in-mode-maps require `home-manager switch` + a GUI frame — but these are out-of-store-symlinked `lisp/` edits, so just restart Emacs (no rebuild). Run `/ck:check` for gap analysis + peer review.
