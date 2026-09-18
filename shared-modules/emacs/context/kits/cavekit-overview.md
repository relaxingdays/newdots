---
created: "2026-09-14"
last_edited: "2026-09-15"
---

# Cavekit Overview

## Project
Emacs config (dotfiles module `shared-modules/emacs`) — modular & scalable
structure. Nix-managed packages, modular plain-elisp feature modules, declarative
per-feature registry with dependency ordering + binary declaration. The
scaffolding (config-core + nix-integration) and the first feature set (foundation,
programming, note-taking) are **built** and activated. This pass adds a dedicated
**keybinds** domain: a coherent `SPC` leader taxonomy + which-key groups, a `C-SPC`
tmux-style window prefix with `C-hjkl` nav, and a `,` localleader.

## Domain Index
| Domain | File | Summary | Status | Reqs |
|--------|------|---------|--------|------|
| config-core | cavekit-config-core.md | Elisp bootstrap, module loader, authoring convention, sane defaults | Built | 5 |
| nix-integration | cavekit-nix-integration.md | Per-feature registry, dep-ordered build, symlink resolution, binary resolution (R5) | Built | 5 |
| devshell | cavekit-devshell.md | Standalone Nix flake devshell for cavekit tooling in the emacs dir | Done | 3 |
| foundation | cavekit-foundation.md | Shared UX: completion, editing, evil+leader, appearance, dired | Built | 5 |
| programming | cavekit-programming.md | eglot, treesit, magit, devshell(envrc), lang-nix/elisp/typst | Built | 7 |
| notetaking | cavekit-notetaking.md | org, org-roam, org-typst (ox-typst export) | Built | 3 |
| keybinds | cavekit-keybinds.md | SPC leader taxonomy + which-key groups, C-SPC window prefix + C-hjkl nav, `,` localleader | Built | 6 |
| writing | cavekit-writing.md | pdf-tools, jinx (spell), olivetti, tempel | Built | 4 |
| polish | cavekit-polish.md | nerd-icons, helpful, vundo, completion-extras (embark-consult+wgrep), + evil-collection org/agenda tweak | Built | 5 |
| tooling | cavekit-tooling.md | vterm, workspaces (tabspaces + tab-bar) | Built | 2 |
| ui-presentation | cavekit-ui-presentation.md | display-buffer rules: capture floating pane, help side window, magit full-frame, vterm same-window, bottom popups | Built · R2 re-polished (DRAFT) | 6 |
| visuals | cavekit-visuals.md | typography (JetBrains Mono 14pt), org-modern (+ variable-pitch prose) | Built | 2 |
| browsing | cavekit-browsing.md | eww-only browsing (Kagi search, SPC ", link-hint, evil, capture-from-page) | DRAFT | 5 |

## Cross-Reference Map
| Domain A | Interacts With | Interaction Type |
|----------|---------------|-----------------|
| nix-integration | config-core | Produces the dependency-ordered enabled-features list (nix → elisp); symlinks the `emacs/` config root the loader relies on. |
| config-core | nix-integration | Consumes the ordered list at runtime; defines the `init-<feature>.el` names and config-root layout that nix-integration symlinks/gates. |
| foundation | nix-integration | Its 5 features populate the registry (R1) and declare the `ripgrep` binary (R5). |
| programming | nix-integration | Its 7 features populate the registry (R1) and declare `git`/`direnv`/`nixd`/`tinymist`/`typst` binaries (R5). |
| notetaking | nix-integration | Its 3 features populate the registry (R1); `org-typst` reuses the shared `typst` binary (R5 dedup). |
| foundation | programming | eglot completions surface through foundation/completion's `corfu`/`cape`; programming features register leader binds via foundation/evil's shared definer. |
| programming | notetaking | `lang-typst` and `org-typst` share the `typst` compiler binary (deduplicated); `tinymist` LSP is lang-typst-only. |
| foundation / programming / notetaking | config-core | Each feature is an `init-<name>.el` module the loader `require`s in dependency order. |
| keybinds | foundation | Extends evil (R3) with `my/localleader-def`/`my/localleader-set`; relocates global `SPC w`/`SPC q` out of evil; owns which-key group labels + `C-SPC`/`C-hjkl`. |
| keybinds | foundation / programming / notetaking | Each feature self-registers its leader/localleader leaves under the shared taxonomy (magit `SPC g g`, eglot `+code`, org `+org`+`,`, org-roam `+notes`, lang-typst `,p`, lang-elisp `,e/b/r`). |
| keybinds | nix-integration | New `keybinds` feature joins the registry (R1); `deps=[evil]`, no package/binary. |
| writing | foundation / programming / notetaking | tempel feeds foundation/completion capf; jinx spell-checks org (notetaking) + typst (programming) buffers; pdf-tools views their compiled PDFs. Toggles join keybinds `+toggle`. Declares jinx binaries (nix-integration R5). |
| polish | foundation / keybinds | nerd-icons → marginalia/corfu (completion) + dirvish; helpful remaps upgrade keybinds `+help`; vundo adds `SPC u`; completion-extras `deps=[completion]`; R5 edits the evil feature's `evil-collection-mode-list` (org/agenda). Declares Nerd Font (R5). |
| tooling | keybinds / foundation | vterm adds `SPC '`; workspaces adds `C-SPC s/c/r` to `my/window-map` and its picker flows through completion's vertico/orderless. |
| ui-presentation | notetaking / programming / tooling / polish | Routes their transient buffers via `display-buffer-alist`: org-capture→floating pane, magit→full-frame, vterm→same-window, help/embark/compilation→side/bottom. Owns no commands, only placement. |
| browsing | notetaking / foundation / keybinds | eww-only web browsing; adds web capture templates + eww store-link to org (notetaking R1), `eww` to evil-collection (foundation R3), `SPC "` leaf (keybinds). Feature `browsing` (link-hint). |
| visuals | foundation / notetaking | typography sets the JetBrains Mono default/fixed-pitch + variable-pitch faces (sits alongside appearance R4); org-modern styles org (notetaking R1) and consumes the variable-pitch face for prose. |

## Dependency Graph
- **Scaffolding tier (built):** `nix-integration` (R1–R4) + `config-core` meet at one interface — the generated ordered enabled-features list file + the `emacs/` config-root layout.
- **Schema extension:** `nix-integration` R5 (binaries) is a prerequisite for any feature that declares `binaries` (foundation/completion, all programming `lang-*`/tooling, notetaking/org-typst). Build R5 before wiring those features' binaries into `home.nix`.
- **Feature tier (this pass):** `foundation` is the base — its `completion`/`corfu` and `evil` leader-definer are consumed (softly) by `programming` and `notetaking`. Within programming, `lang-nix`/`lang-typst` depend on `eglot`+`treesit`. Within notetaking, `org-roam`/`org-typst` depend on `org`. `lang-typst` ↔ `org-typst` share Typst binaries.
- `devshell` (kit) is independent/shipped — the Nix devshell that runs cavekit tooling from this directory. (Distinct from the `devshell` *feature* in programming, which is envrc/direnv editor integration.)
- **keybinds tier (this pass):** depends on `foundation`/evil (leader infra) and touches most feature modules (they self-register leaves). One new `keybinds` feature owns the scheme; existing feature modules gain/adjust their leader binds.

## Notes
- 30 features (29 prior + `browsing`; polish R5 / browsing R3 are evil-feature *tweaks*, not new features), each a `features/<name>.nix` (`{ enable; deps ? []; packages = epkgs:…; binaries ? pkgs:… }`) + `emacs/lisp/init-<name>.el` pair, registered manually in `features/default.nix` imports. `ui-popups` (ui-presentation) has zero packages — pure `display-buffer-alist` config.
- Refinements cycle (2026-09-16) also amends built features: ui-popups R2 (capture → undecorated mauve-bordered floating pane), org R1 (org-capture idle-preload for low first-capture latency), vterm R1 (`:commands` autoload fix). New Nix font dep: JetBrains Mono (typography). New Emacs pkg: org-modern.
- Enhancement pass (writing/polish/tooling) declares two new non-Emacs deps via R5: `enchant`+`en_US` dict (jinx) and a Nerd Font (nerd-icons) — both flagged verify-at-switch (dict discovery / GUI font rendering).
- Editor defaults + leader keybindings mirror the user's nixvim + tmux configs (relative line numbers, 2-space/expandtab, smartcase; telescope cluster `SPC ff/fg/fb/ft`, `SPC d`, `;`↔`:`; tmux-style `C-SPC` window prefix + `C-hjkl` nav). GUI-only.
- Theme: all families installed (ef-themes, doom-themes, catppuccin, modus built-in); default **catppuccin-mocha**.
