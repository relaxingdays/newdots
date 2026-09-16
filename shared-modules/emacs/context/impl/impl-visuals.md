---
created: "2026-09-16"
last_edited: "2026-09-16"
---

# Implementation — visuals refinements

Build site: context/plans/build-site-visuals.md

## Status: 5/5 tasks DONE

| Task | What | Files |
|------|------|-------|
| T-001 | typography: JetBrains Mono default/fixed-pitch @140, line-spacing 0.1, no ligatures, variable-pitch (Helvetica Neue); declares jetbrains-mono font | features/typography.nix, emacs/lisp/init-typography.el, features/default.nix |
| T-002 | org-modern: org-modern-mode + hidden markers + scaled headings + variable-pitch prose; org-block/code/table/etc inherit fixed-pitch | features/org-modern.nix, emacs/lisp/init-org-modern.el, features/default.nix |
| T-003 | ui-popups R2: capture child-frame → undecorated + 2px mauve `child-frame-border` + 80×18 centered (help/results rules unchanged) | emacs/lisp/init-ui-popups.el |
| T-004 | org: idle-timer preload of org-capture (snappy first `SPC o c`) | emacs/lisp/init-org.el |
| T-005 | vterm: `:commands (vterm vterm-other-window)` so `SPC '` resolves | emacs/lisp/init-vterm.el |

Registry: 2 features added (typography, org-modern) → 29 total.

## Validation
- Sandbox-verified: `typography.nix` + `org-modern.nix` parse; resolver toposort passes (29 features) with `jetbrains-mono` in resolved binaries (asserted in check-resolver.sh); all touched modules lint clean; `init-typography` batch-loads (line-spacing 0.1, `my/apply-fonts` defined); `init-ui-popups` reloads (capture rule now undecorated/bordered). check-resolver mock extended for `jetbrains-mono`.
- Deferred to `home-manager switch` + GUI: JetBrains Mono rendering (font-linked on darwin), line-spacing/no-ligatures look, org-modern prettification + proportional-prose/mono-code mix, the polished floating capture pane, first-capture latency, `SPC '` live.

## Notes / follow-ups on real machine
- **Variable-pitch prose font** = "Helvetica Neue" (macOS system). Change `my/prose-font` in init-typography.el to taste (e.g. a reading font).
- **JetBrains Mono** provisioned via `home.packages` font-linking (darwin `~/Library/Fonts/HomeManager`). If text isn't JetBrains Mono after switch, confirm the font registered; icons still come from the Nerd symbols font (fontconfig fallback).
- Heading scaling uses relative `:height` on `org-level-*`; adjust if org-modern's own styling clashes.
