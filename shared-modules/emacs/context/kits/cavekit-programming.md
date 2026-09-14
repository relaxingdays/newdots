---
created: "2026-09-14"
last_edited: "2026-09-14"
complexity: medium
---

# Cavekit: programming

## Scope
Code-editing capabilities: LSP, tree-sitter, git porcelain, per-project Nix
devshell integration, and per-language support (Nix, Emacs Lisp, Typst). Builds on
the [foundation](cavekit-foundation.md) UX layer — completions surface through
foundation's `corfu`/`cape` stack and leader binds use foundation/evil's shared
definer.

Each requirement is one feature, delivered as a `features/<name>.nix`
(`{ enable; deps ? []; packages = epkgs: [...]; binaries ? pkgs: [...]; }`) +
`emacs/lisp/init-<name>.el` pair, registered manually in `features/default.nix`
(see [nix-integration](cavekit-nix-integration.md) R1). Feature `deps` below are
other feature names.

## Requirements

### R1: eglot
**Description:** The built-in `eglot` LSP client, auto-starting on supported
language major-mode hooks, with completions routed through foundation's `corfu`.
The shared LSP substrate the `lang-*` features build on.
**Acceptance Criteria:**
- [ ] `eglot` (built into Emacs 30) is configured; `init-eglot` loads without error and `(provide 'init-eglot)`.
- [ ] `eglot-ensure` (or equivalent) is added to the major-mode hooks of configured LSP languages so eglot auto-starts when such a buffer opens.
- [ ] Eglot completions are exposed through foundation/completion's `corfu` popup (eglot's capf participates in the `cape`/`corfu` stack; no separate completion UI).
- [ ] This feature declares **no** binary of its own (`binaries` omitted / empty); language servers are declared by the `lang-*` features and/or provided by devshells.
**Dependencies:** none (feature). Cross-kit: [foundation](cavekit-foundation.md) R1 (completion surfaces through `corfu`/`cape`).

### R2: treesit
**Description:** Tree-sitter setup: grammar management and remapping of legacy
major modes to their `*-ts-mode` equivalents for configured languages.
**Acceptance Criteria:**
- [ ] `init-treesit` loads without error and `(provide 'init-treesit)`.
- [ ] `major-mode-remap-alist` (or `treesit` remapping) maps configured legacy modes to their `*-ts-mode` so those modes activate tree-sitter.
- [ ] Grammars for the configured languages are managed/available so opening such a file activates the `*-ts-mode` without a missing-grammar error.
- [ ] For a configured language, opening a file yields `major-mode` ending in `-ts-mode` (tree-sitter font-lock active, no legacy font-lock regression).
**Dependencies:** none (feature). Cross-kit: consumed by `lang-nix` (R5) and `lang-typst` (R7).

### R3: magit
**Description:** The `magit` git porcelain, with an optional leader entry point.
**Acceptance Criteria:**
- [ ] Enabled closure includes `epkgs.magit`.
- [ ] `init-magit` loads without error and `(provide 'init-magit)`.
- [ ] Declares the `git` binary via the `binaries` field (nix-integration R5); after activation `git` is on `PATH`.
- [ ] When the shared leader-definer is available, `SPC g` (registered through foundation/evil's shared definer) opens `magit-status`; the registration is **guarded** so `init-magit` loads cleanly when `evil` is disabled (magit remains usable via `M-x`).
**Dependencies:** none (feature). Cross-kit: [foundation](cavekit-foundation.md) R3 (leader-definer); [nix-integration](cavekit-nix-integration.md) R5 (`git` binary).

### R4: devshell
**Description:** `envrc` + `direnv` integration so a project's Nix devshell
environment (`.envrc` with `use flake`) is applied **buffer-locally**
(`exec-path` / `process-environment`), letting eglot, compilation, and shells pick
up project-local tools rather than only global ones.
**Acceptance Criteria:**
- [ ] Enabled closure includes `epkgs.envrc`.
- [ ] `init-devshell` loads without error and `(provide 'init-devshell)`.
- [ ] `envrc-global-mode` (or equivalent) is active so entering a directory with an allowed `.envrc` applies its environment.
- [ ] The applied environment is **buffer-local**: `exec-path` / `process-environment` reflect the project's devshell in that project's buffers and do not leak globally to unrelated buffers.
- [ ] Declares the `direnv` binary via the `binaries` field (nix-integration R5); after activation `direnv` is on `PATH`.
- [ ] With a project `.envrc` (`use flake`) allowed, eglot/compile launched from that project's buffer sees the devshell's tools on `exec-path`.
**Dependencies:** none (feature). Cross-kit: [nix-integration](cavekit-nix-integration.md) R5 (`direnv` binary); complements [R1 eglot](#r1-eglot) by supplying project-local LSP binaries.

### R5: lang-nix
**Description:** Nix language support: `nix-ts-mode` with the `nixd` LSP.
**Acceptance Criteria:**
- [ ] Enabled closure includes `epkgs.nix-ts-mode`.
- [ ] `init-lang-nix` loads without error and `(provide 'init-lang-nix)`.
- [ ] Opening a `.nix` file activates `nix-ts-mode` (tree-sitter, via R2).
- [ ] Eglot auto-starts in `nix-ts-mode` buffers using the `nixd` server (via R1).
- [ ] Declares the `nixd` binary via the `binaries` field (nix-integration R5) as a **global fallback**; a project devshell (R4) may override it on `exec-path`.
- [ ] `deps` = `[ eglot, treesit ]`.
**Dependencies:** eglot (R1), treesit (R2). Cross-kit: [nix-integration](cavekit-nix-integration.md) R5 (`nixd` binary); devshell (R4) may override the LSP binary per project.

### R6: lang-elisp
**Description:** Built-in Emacs Lisp editing conventions matching the project's
authoring style — no LSP, no third-party package, no binary.
**Acceptance Criteria:**
- [ ] `init-lang-elisp` loads without error and `(provide 'init-lang-elisp)`.
- [ ] Configures `emacs-lisp-mode` editing conventions consistent with this project's authoring style (e.g. indentation/lexical-binding expectations); adds no third-party Emacs package to the closure and declares no binary.
- [ ] `deps` = `[]` (does not depend on eglot or treesit).
**Dependencies:** none. Cross-kit: none.

### R7: lang-typst
**Description:** Typst support: `typst-ts-mode`, the `tinymist` LSP via eglot, and
live preview, with a leader key to toggle preview (mirrors the user's Neovim
`SPC p`).
**Acceptance Criteria:**
- [ ] Enabled closure includes `epkgs.typst-ts-mode` and the preview package (`epkgs.typst-preview`, or tinymist's built-in preview if used).
- [ ] `init-lang-typst` loads without error and `(provide 'init-lang-typst)`.
- [ ] Opening a `.typ` file activates `typst-ts-mode` (tree-sitter, via R2).
- [ ] Eglot auto-starts in `typst-ts-mode` buffers using the `tinymist` server (via R1).
- [ ] Declares the `tinymist` and `typst` binaries via the `binaries` field (nix-integration R5); after activation both are on `PATH`.
- [ ] When the shared leader-definer is available, `SPC p` (registered through foundation/evil's shared definer) toggles Typst live preview; the registration is **guarded** so `init-lang-typst` loads cleanly when `evil` is disabled.
- [ ] `deps` = `[ eglot, treesit ]`.
**Dependencies:** eglot (R1), treesit (R2). Cross-kit: [foundation](cavekit-foundation.md) R3 (leader-definer); [nix-integration](cavekit-nix-integration.md) R5 (`tinymist`/`typst` binaries); [notetaking](cavekit-notetaking.md) `org-typst` — reuses the `typst` binary declared here (the compiler; not `tinymist`, which is LSP-only).

## Out of Scope
- The completion UI, Evil/leader infrastructure, themes, and file manager (see [foundation](cavekit-foundation.md)).
- Org note export / note-taking workflows (see [notetaking](cavekit-notetaking.md)); this kit covers Typst as a *programming language*, not Org-to-Typst export.
- Languages beyond Nix, Emacs Lisp, and Typst.
- The Nix registry/resolver mechanics and the `binaries` schema itself (see [nix-integration](cavekit-nix-integration.md)); this kit only *declares* the binaries each feature needs.

## Cross-References
- See also: [cavekit-foundation.md](cavekit-foundation.md) — completions surface through its `corfu`/`cape` stack (R1); leader binds (`SPC g`, `SPC p`) use its shared leader-definer (R3).
- See also: [cavekit-nix-integration.md](cavekit-nix-integration.md) — registry (R1) that installs these packages and R5 that resolves the `git`/`direnv`/`nixd`/`tinymist`/`typst` binaries declared here.
- See also: [cavekit-config-core.md](cavekit-config-core.md) — loader/bootstrap that requires these `init-<feature>` modules.
- See also: [cavekit-notetaking.md](cavekit-notetaking.md) — `org-typst` shares the `typst`/`tinymist` binaries declared by `lang-typst` (R7).

## Validation Notes
- Checkable in-sandbox: package presence in the enabled closure and dep-closure ordering (`nix-instantiate` / eval), and per-feature clean load, `*-ts-mode` activation, eglot hook wiring, and keybindings via `emacs --batch`.
- Requires a real `home-manager switch` to fully verify: language-server binaries on `PATH` (`nixd`/`tinymist`/`typst`/`git`/`direnv`), buffer-local devshell env from a real `.envrc` (R4), a live LSP session, and Typst live preview (R7).

## Changelog
- 2026-09-14: Initial draft (eglot, treesit, magit, devshell, lang-nix, lang-elisp, lang-typst).
