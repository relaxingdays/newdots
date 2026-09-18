# Loop Log — Cavekit Scaffolding build

Build site: context/plans/build-site.md

### Iteration 1 — 2026-09-14 (Wave 1, Tier 0)
- T-001: early-init.el bootstrap — DONE. Files: emacs/early-init.el. Build P, Tests P (load+byte-compile). Next: —
- T-002: init.el orchestrator + load-path — DONE. Files: emacs/init.el. Build P, Tests P.
- T-004: convention doc + 2 stubs — DONE. Files: emacs/README.md, lisp/init-example-a.el, lisp/init-example-b.el. Build P, Tests P.
- T-005: core defaults + state isolation — DONE. Files: emacs/lisp/core-defaults.el. Build P, Tests P.
- T-006: feature file schema + 2 files — DONE. Files: features/example-a.nix, features/example-b.nix. Build P (nix parse), Tests P.
- Tier 0 complete (5/5). Next wave: T-007 (Tier 1).

### Iteration 2 — 2026-09-14 (Waves 2–6, Tiers 1–5)
- T-007: manual imports registry — DONE. Files: features/default.nix. Nix parse+eval P.
- T-008: enable filter + strict dep validation — DONE. Files: features/resolve.nix. Unit tests P (happy, missing-dep throw, disabled-dep throw).
- T-009: toposort + union + emit list — DONE. Files: features/resolve.nix. Tests P (order, cycle throw, packages, list text).
- T-010: per-piece symlinks + extraPackages + emit file — DONE. Files: default.nix. Parse+wiring P.
- T-003: elisp module loader — DONE. Files: emacs/lisp/init-loader.el, emacs/init.el. Tests P (order, exclusion, missing non-fatal).
- T-011: clean-load verification — DONE. Files: scripts/check-load.sh. Run P. Removed leftover lisp/keybinding.el.
- T-012: live-edit doc — DONE. Files: emacs/README.md.
- ALL 12 tasks complete. Build done.

## Build site: context/plans/build-site-features.md (15 features + R5)

### Iteration 3 — 2026-09-14 (Wave 1, Tier 0)
- T-001: R5 resolver binaries+dedup+home.packages — DONE. resolve.nix, default.nix. Nix eval P (enabled-only, optional-empty, dedup).
- T-002: evil + shared SPC leader-definer — DONE. features/evil.nix, init-evil.el. Lint P.
- T-003: editing (project/which-key/pairs + 2-space/smartcase) — DONE. editing.nix, init-editing.el. Lint P.
- T-004: appearance (all themes, catppuccin-mocha, modeline, rel numbers) — DONE. appearance.nix, init-appearance.el. Lint P.
- T-005: completion core (vertico stack + posframe) — DONE. completion.nix, init-completion.el. Lint P.
- T-006: eglot base (corfu routing) — DONE. eglot.nix, init-eglot.el. Lint P.
- T-007: treesit (Nix grammars + ts remap) — DONE. treesit.nix, init-treesit.el. Lint P.
- T-008: lang-elisp conventions — DONE. lang-elisp.nix, init-lang-elisp.el. Lint P.
- T-009: org base (capture/agenda/todo) — DONE. org.nix, init-org.el. Lint P.
- Registry rewritten (15 features, examples removed). check-load.sh: strict core compile + package-free feature lint. Clean load P, core byte-compile P (0 warn). Tier gate: codex CLI flag mismatch (--approval-mode removed) → skipped.

### Iteration 4 — 2026-09-14 (Wave 2, Tier 1)
- T-010: completion leader SPC ff/fg/fb/ft + ripgrep — DONE. init-completion.el, completion.nix. Lint P.
- T-011: dired (dirvish + SPC d) — DONE. dired.nix, init-dired.el. Lint P.
- T-012: magit (git binary + SPC g) — DONE. magit.nix, init-magit.el. Lint P.
- T-013: devshell (envrc/direnv buffer-local) — DONE. devshell.nix, init-devshell.el. Lint P.
- T-014: lang-nix (nix-ts-mode + nixd) — DONE. lang-nix.nix, init-lang-nix.el. Lint P.
- T-015: lang-typst (typst-ts-mode + tinymist + preview + SPC p) — DONE. lang-typst.nix, init-lang-typst.el. Lint P.
- T-016: org-roam (SQLite backlinks + autosync) — DONE. org-roam.nix, init-org-roam.el. Lint P.
- T-017: org-typst (ox-typst export) — DONE. org-typst.nix, init-org-typst.el. Lint P.
- All 15 feature modules lint clean.

### Iteration 5 — 2026-09-14 (Wave 3, Tier 2)
- T-018: R5 dedup validation (lang-typst + org-typst → single typst) — DONE. scripts/check-resolver.sh. Nix eval P (typst count == 1, ordering asserts P).
- ALL 18 tasks complete. Build done. Full runtime verification pending `home-manager switch`.

## Build site: context/plans/build-site-keybinds.md (leader scheme + C-SPC windows + `,` localleader)

### Iteration 6 — 2026-09-15 (Wave 1, Tier 0)
- T-001: evil-infra — my/localleader-def + compile-safe my/localleader-set; removed global SPC w/SPC q. init-evil.el. Lint P.

### Iteration 7 — 2026-09-15 (Wave 2, Tier 1 + same-file Tier 2)
- T-002: keybinds feature + which-key group labels + SPC SPC/SPC w. keybinds.nix, default.nix, init-keybinds.el. Nix parse + resolver toposort (keybinds after evil) P; batch-load P (C-SPC prefix, C-h windmove, F1 help).
- T-003: C-SPC window prefix (hjkl split + d/z/=/o) + C-hjkl windmove + help→F1. init-keybinds.el. Batch-load P.
- T-004: built-in groups +file-ops/+buffer/+project/+help/+toggle/+quit. init-keybinds.el. Lint P.
- T-005: org +org (oa/oc/ol) + org `,` localleader (core+insert+clock). init-org.el. Lint P.
- T-006: lang-typst preview SPC p → `,p`; +`,c` compile. init-lang-typst.el. Lint P.
- T-007: lang-elisp `,e/,b/,r`. init-lang-elisp.el. Lint P.

### Iteration 8 — 2026-09-15 (Wave 3, Tier 2 leaves)
- T-008: completion +fr/fl/bb. init-completion.el. Lint P.
- T-009: magit SPC g → gg + gb/gl. init-magit.el. Lint P.
- T-010: eglot +code ca/cr/cd/cR/cf/ce. init-eglot.el. Lint P.
- T-011: org-roam +notes nf/ni/nc/nt/nb. init-org-roam.el. Lint P.
- ALL 11 tasks complete. Build done. Live keybinding/which-key/windmove verification pending `home-manager switch` + GUI (out-of-store symlinks → restart Emacs, no rebuild).

## Build site: context/plans/build-site-enhancements.md (writing + polish + tooling)

### Iteration 9 — 2026-09-16 (single flat wave, Tier 0, 11 tasks)
- T-001 pdf-tools · T-002 jinx (SPC t s) · T-003 olivetti (SPC t z) · T-004 tempel — DONE. features/*.nix + init-*.el. Lint P.
- T-005 nerd-icons (deps completion+dired, load-safe) · T-006 helpful ([remap describe-*]) · T-007 vundo (SPC u) · T-008 completion-extras (deps completion) — DONE. Lint P.
- T-009 evil tweak: org/org-agenda → evil-collection-mode-list — DONE. init-evil.el. Lint P.
- T-010 vterm (SPC ', fish) · T-011 workspaces (tabspaces, C-SPC S/K/r) — DONE. Lint P.
- Registry now 26 features. Validated: all nix parse, resolver toposort+dedup (new deps + enchant/nerd-font asserts) P, all modules lint clean. Tier gate: codex unavailable → skipped.
- ALL 11 tasks complete. Build done. Runtime (fonts/dict/vterm/live keybinds) pending `home-manager switch` + GUI.

## Build site: context/plans/build-site-ui.md (transient UI window placement)

### Iteration 10 — 2026-09-16 (single task, Tier 0)
- T-001: ui-popups feature — display-buffer-alist rules (capture child-frame, help side-window, vterm same-window, bottom popups) + magit full-frame. features/ui-popups.nix, init-ui-popups.el, features/default.nix (27 features). Nix parse + resolver toposort P; lint P; batch-load P (4 rules added, vterm rule present). Zero packages.
- ALL 1 task complete. Build done. GUI placement pending `home-manager switch` + GUI.

## Build site: context/plans/build-site-visuals.md (typography + org-modern + tweaks)

### Iteration 11 — 2026-09-16 (single flat wave, Tier 0, 5 tasks)
- T-001 typography (JetBrains Mono @140, spacing 0.1, no ligatures, variable-pitch; jetbrains-mono font) — DONE. features/typography.nix, init-typography.el. Batch-load P.
- T-002 org-modern (org-modern + variable-pitch prose + scaled headings; code/tables fixed-pitch) — DONE. features/org-modern.nix, init-org-modern.el. Lint P.
- T-003 ui-popups R2 capture pane (undecorated + mauve border + 80x18) — DONE. init-ui-popups.el. Reload P.
- T-004 org idle-preload org-capture — DONE. init-org.el. Lint P.
- T-005 vterm :commands — DONE. init-vterm.el. Lint P.
- Registry 29 features. Validated: nix parse, resolver toposort+binaries (jetbrains-mono asserted), lint, batch-loads. check-resolver mock extended.
- ALL 5 tasks complete. Build done. Font/org-modern/pane rendering pending `home-manager switch` + GUI.

### Iteration 12 — 2026-09-16 (browsing, single flat wave, Tier 0, 3 tasks)
- T-001 browsing feature (eww-only): browse-url→eww, Kagi search, SPC " same-window (my/eww-here), link-hint (f), capture (c→my/eww-capture, wl/wq) — DONE. features/browsing.nix, init-browsing.el, features/default.nix. Lint P, resolver P.
- T-002 org web templates wl/wq + ol-eww require — DONE. init-org.el. Lint P.
- T-003 evil-collection-mode-list += eww — DONE. init-evil.el. Lint P.
- Registry 30 features (browsing, pkg link-hint). Validated: nix parse, resolver (browsing enabled + in ordered list), browsing.packages→link-hint, check-load lint all clean.
- ALL 3 complete. F-001-safe (my/leader-set + general-define-key). eww/Kagi/link-hint/capture flow pending home-manager switch + GUI.
