---
created: "2026-09-16"
last_edited: "2026-09-16"
complexity: medium
---

# Cavekit: visuals

## Scope
Typography and prose/org visual styling: the config's fonts (family, size, spacing,
ligatures) and the Org visual treatment (org-modern prettification + proportional
prose while code/tables stay monospace). Two features layered on the existing UX:
`typography` and `org-modern`.

This is a **personal** config where the concrete package/face/value mapping IS the
deliverable, so this kit names specific fonts, faces, packages, and values by design;
the requirement tables are acceptance data.

Target: Emacs 30.2, **GUI-only**, Nix-managed (emacs-overlay `epkgs`). Each requirement
is one feature delivered as a `features/<name>.nix`
(`{ enable = true; deps ? [ ]; packages = epkgs: [ ... ]; binaries ? pkgs: [ ... ]; }`)
+ `emacs/lisp/init-<name>.el` (ending in `(provide 'init-<name>)`), registered manually
in `features/default.nix` (see [nix-integration](cavekit-nix-integration.md) R1). Fonts
are declared via the `binaries` field and provisioned by home-manager font-linking
(on darwin into `~/Library/Fonts/HomeManager`, not `PATH`).

## Requirements

### R1: typography
**Description:** The base fonts: **JetBrains Mono** as the fixed-pitch/default face at
~14pt with modest line-spacing and **ligatures off**, plus a proportional face used by
prose (variable-pitch).
**Acceptance Criteria:**
- [ ] `features/typography.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ ]; binaries = pkgs: [ pkgs.jetbrains-mono ]; }` (no Emacs package; declares the JetBrains Mono font) and is added to the imports list (nix-integration R1).
- [ ] `init-typography` loads without error and `(provide 'init-typography)`.
- [ ] The `default` and `fixed-pitch` faces are set to **JetBrains Mono** at height ~140 (≈14pt).
- [ ] The frame `font` is also set (e.g. via `default-frame-alist`) so **newly created frames — including `display-buffer` child-frames / floating panes — render in JetBrains Mono**, not a fallback (setting only the `default` face is not inherited by child-frames).
- [ ] Line-spacing is set to a modest value (`line-spacing` ≈ 0.1).
- [ ] Ligatures are **not** enabled (no ligature/composition mode is turned on).
- [ ] The `variable-pitch` face is set to a proportional font (a clean system/proportional family; tweakable) for use by prose (org R2).
- [ ] Declares the JetBrains Mono font via the `binaries` field (nix-integration R5); after activation the font is installed (font-linked on darwin) so faces render in JetBrains Mono (not a fallback). Flag verify-at-switch (GUI font rendering).
- [ ] `deps` = `[ ]`.
**Dependencies:** none. Cross-kit: [nix-integration](cavekit-nix-integration.md) R5 (font); [visuals R2](#r2-org-modern) (variable-pitch consumed by org prose); [appearance](cavekit-foundation.md) R4 (theme/faces this sits alongside).

### R2: org-modern
**Description:** Org visual treatment: `org-modern` prettification (headings, bullets,
tables, tags, blocks), scaled headings, hidden emphasis markers, and **variable-pitch
prose** — proportional text for prose while code blocks and tables stay monospace.
**Acceptance Criteria:**
- [ ] `features/org-modern.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ epkgs.org-modern ]; }` and is added to the imports list (nix-integration R1).
- [ ] `init-org-modern` loads without error and `(provide 'init-org-modern)`.
- [ ] `org-modern-mode` is enabled in Org buffers (via `org-mode-hook` or the global mode).
- [ ] Emphasis markers are hidden (`org-hide-emphasis-markers` = t) and headings are scaled (Org level faces larger, e.g. via `org-modern`/face height).
- [ ] `variable-pitch-mode` is enabled in Org buffers so prose is proportional (using the R1 `variable-pitch` face).
- [ ] **org-capture buffers stay monospace** — `variable-pitch-mode` is disabled in the capture buffer (via `org-capture-mode-hook`), so quick capture entry renders in JetBrains Mono (the `default` face), not the proportional prose font.
- [ ] Code blocks, inline code, and tables stay **monospace**: `org-block`, `org-code`, `org-verbatim`, `org-table`, and `org-meta-line` inherit `fixed-pitch`.
- [ ] `deps` = `[ ]` (org is built-in; org-modern hooks `org-mode`).
**Dependencies:** none (org is built-in). Cross-kit: [notetaking](cavekit-notetaking.md) R1 (org base); [visuals R1](#r1-typography) (the `variable-pitch`/`fixed-pitch` faces it uses).

## Out of Scope
- Theme colors, modeline, icons, line numbers, hl-line (see [appearance](cavekit-foundation.md) R4, [polish](cavekit-polish.md) R1 nerd-icons).
- Window placement / floating panes (see [ui-presentation](cavekit-ui-presentation.md)).
- Org note-taking behavior, capture, agenda, roam (see [notetaking](cavekit-notetaking.md)); this kit only styles Org's *appearance*.
- The Nix registry/resolver mechanics and the `binaries` schema (see [nix-integration](cavekit-nix-integration.md)); this kit only declares the JetBrains Mono font.

## Cross-References
- See also: [cavekit-foundation.md](cavekit-foundation.md) — R4 (appearance: theme/modeline/line-numbers) which these fonts sit alongside.
- See also: [cavekit-notetaking.md](cavekit-notetaking.md) — R1 (org base) whose *appearance* R2 here styles.
- See also: [cavekit-nix-integration.md](cavekit-nix-integration.md) — R1 registers the typography/org-modern features; R5 resolves the JetBrains Mono font declared by R1.

## Validation Notes
- Checkable in-sandbox (`nix-instantiate` / eval, `emacs --batch`, lint, grep): `features/typography.nix` + `features/org-modern.nix` parse and resolve (`deps=[]`); each `init-<name>` loads clean and `(provide ...)`s; the face-setting forms are present (`default`/`fixed-pitch` = JetBrains Mono @140, `line-spacing` ≈ 0.1, no ligature mode, `variable-pitch` set), `org-modern-mode` + `org-hide-emphasis-markers` + `variable-pitch-mode` hooks present, and `org-block`/`org-table`/etc. set to inherit `fixed-pitch`; `org-modern` in the closure; JetBrains Mono declared in `binaries`.
- Requires a real `home-manager switch` + a GUI frame to fully verify: JetBrains Mono actually rendering (font-linked on darwin), line-spacing/no-ligatures visually, org-modern prettification, scaled headings, and the mixed proportional-prose / monospace-code look.

## Changelog
- 2026-09-16: Initial draft (typography: JetBrains Mono 14pt / line-spacing 0.1 /
  ligatures off / variable-pitch face; org-modern: org-modern + variable-pitch prose +
  scaled headings + hidden markers, code/tables fixed-pitch). Variable-pitch prose font
  left at a sensible proportional default (tweakable).
