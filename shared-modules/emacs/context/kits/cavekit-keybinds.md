---
created: "2026-09-15"
last_edited: "2026-09-15"
complexity: medium
---

# Cavekit: keybinds

## Scope
The complete, concrete key→command map for this personal Emacs config: the `SPC`
leader taxonomy and which-key group labels, the `C-SPC` window-management prefix
and `C-hjkl` directional window navigation, the `,` localleader infrastructure and
its per-major-mode leaf sets, and the built-in-command leader groups. For this
config the concrete mapping **is** the deliverable, so this kit names specific
keys, commands, and packages by design; the key tables below are the acceptance
criteria.

This kit introduces one new feature, `keybinds`, delivered as `features/keybinds.nix`
(`{ enable = true; deps = [ "evil" ]; packages = epkgs: [ ]; }`) +
`emacs/lisp/init-keybinds.el`, registered manually in `features/default.nix` (see
[nix-integration](cavekit-nix-integration.md) R1). It also **extends** the
leader-key infrastructure that lives in [foundation](cavekit-foundation.md) R3
(evil) with a localleader definer, and it **relocates** the global `SPC w`/`SPC q`
binds out of the evil feature into `keybinds`.

Target: Emacs 30.2, **GUI-only** (the user never runs terminal Emacs). Evil +
`general.el` (from the evil feature); `which-key` (from the editing feature);
`windmove` and `project.el` are built in. No package beyond the evil feature's is
required.

**Ownership** is load-bearing here: each leaf is registered by the feature that
owns the underlying command, via the compile-safe `my/leader-set` /
`my/localleader-set` **functions** (never the macros) inside
`(with-eval-after-load 'init-evil ...)`. The `keybinds` feature owns the which-key
group labels, the window prefix/nav, `help-char`→F1, and the built-in-command
groups; other features own their own leaves (see R5).

## Requirements

### R1: Leader taxonomy + which-key group labels
**Description:** A single, coherent `SPC` leader taxonomy: a fixed set of prefix
groups, each with a which-key label, plus the two top-level leaves. The `keybinds`
feature owns the group labels (so which-key shows a consistent `+group` name for
every prefix regardless of which feature populated its leaves) and the two
top-level leaves `SPC SPC` and `SPC w`.
**Acceptance Criteria:**
- [ ] `keybinds` feature exists: `features/keybinds.nix` returns `{ enable = true; deps = [ "evil" ]; packages = epkgs: [ ]; }` and is added to the `features/default.nix` imports list (nix-integration R1); `init-keybinds` loads without error and `(provide 'init-keybinds)`.
- [ ] `SPC SPC` is bound to `execute-extended-command` (M-x) in normal/visual/motion state.
- [ ] `SPC w` is bound to `save-buffer` in normal/visual/motion state (KEPT — nvim muscle memory; relocated here from the evil feature, see R6).
- [ ] which-key shows these group labels for the corresponding `SPC` prefixes: `f`=`+file/find`, `b`=`+buffer`, `p`=`+project`, `g`=`+git`, `c`=`+code`, `o`=`+org`, `n`=`+notes`, `h`=`+help`, `t`=`+toggle`, `q`=`+quit`.
- [ ] The group labels are registered by the `keybinds` feature (not by the individual leaf-owning features), so a group shows its `+label` even when only some of its leaves are enabled.
- [ ] Group-label and top-level-leaf registration goes through the compile-safe `my/leader-set` **function** inside `(with-eval-after-load 'init-evil ...)`, so `init-keybinds` loads cleanly when `evil` is disabled (F-001-class rule, see Validation Notes).

Leader taxonomy (top level):

| Key | Command | Owner |
|-----|---------|-------|
| `SPC SPC` | `execute-extended-command` (M-x) | keybinds |
| `SPC w` | `save-buffer` | keybinds |
| `SPC d` | `dirvish` (at current dir) | dired (foundation R5, unchanged) |
| `SPC f` | `+file/find` group | (leaves: completion + keybinds) |
| `SPC b` | `+buffer` group | (leaves: completion + keybinds) |
| `SPC p` | `+project` group | keybinds |
| `SPC g` | `+git` group | magit |
| `SPC c` | `+code` group | eglot |
| `SPC o` | `+org` group | org |
| `SPC n` | `+notes` group | org-roam |
| `SPC h` | `+help` group | keybinds |
| `SPC t` | `+toggle` group | keybinds |
| `SPC q` | `+quit` group | keybinds |

**Dependencies:** foundation R3 (evil leader-definer + `my/leader-set`), foundation
R2 (`which-key`). Cross-kit: every feature that owns leaves under these groups (R5).

### R2: Window management prefix + directional navigation (GUI-only)
**Description:** A `C-SPC` window-management prefix mirroring the user's tmux
prefix (`C-Space`), plus `C-hjkl` directional window navigation via `windmove`.
Because `C-h` is reused for window-left, help is relocated to `<F1>`. GUI-only: no
tmux-navigator integration, plain `windmove` is sufficient. All owned by the
`keybinds` feature.
**Acceptance Criteria:**
- [ ] `C-SPC` is a global prefix (works in any Evil state, not just normal/visual/motion — a global keymap prefix, not a leader binding).
- [ ] Under the `C-SPC` prefix: `h` splits a new window to the left, `j` below, `k` above, `l` to the right, with focus following the new window; `d` (and `x`, mirroring tmux `prefix x` = kill-pane) closes the current window; `z` toggles zoom/maximize (`delete-other-windows` toggle); `=` runs `balance-windows`; `o` runs `other-window`.
- [ ] `C-h` runs `windmove-left`, `C-j` `windmove-down`, `C-k` `windmove-up`, `C-l` `windmove-right`, as global binds (available in any state).
- [ ] Help is relocated to `<F1>`: `help-char` (and/or the help binding) is set so `<F1>` opens the help prefix; help is NOT lost (`<F1>` plus the `SPC h` group both reach the help commands).
- [ ] GUI-only: the module declares no tmux-navigator package and no external-module dependency; `windmove` (built in) is used directly.
- [ ] Registration for `C-SPC`/`C-hjkl`/`help-char` is unconditional global-map wiring (not leader-gated), so it applies regardless of Evil state.

Window prefix (`C-SPC ...`) and navigation:

| Key | Command | Notes |
|-----|---------|-------|
| `C-SPC h` | split window left (focus follows) | prefix leaf |
| `C-SPC j` | split window down (focus follows) | prefix leaf |
| `C-SPC k` | split window up (focus follows) | prefix leaf |
| `C-SPC l` | split window right (focus follows) | prefix leaf |
| `C-SPC d` | close window (`delete-window`) | prefix leaf |
| `C-SPC x` | close window (`delete-window`) | prefix leaf (tmux `prefix x` = kill-pane) |
| `C-SPC z` | zoom/maximize toggle (`delete-other-windows`) | prefix leaf |
| `C-SPC =` | `balance-windows` | prefix leaf |
| `C-SPC o` | `other-window` | prefix leaf |
| `C-h` | `windmove-left` | global (help→F1) |
| `C-j` | `windmove-down` | global |
| `C-k` | `windmove-up` | global |
| `C-l` | `windmove-right` | global |
| `<F1>` | help prefix | help relocated here |

**Dependencies:** none beyond built-in `windmove`. Note the documented behavior
changes (`C-SPC` was `set-mark-command`, `C-h` was help) in R6.

### R3: Localleader `,` infrastructure + per-mode leaf sets
**Description:** The evil feature gains a localleader definer so features can bind
per-major-mode keys under `,`: a `my/localleader-def` **general definer** (prefix
`,`, states normal/visual) plus a compile-safe `my/localleader-set` **function**
companion to `my/leader-set`. Features register mode-specific binds via
`(with-eval-after-load 'init-evil (my/localleader-set 'MODE-map "k" #'cmd "label"))`.
This requirement covers the infra (added to the evil feature) and the per-mode leaf
sets it enables (org / typst / elisp), each owned by the respective feature.
**Acceptance Criteria:**
- [ ] The evil feature (foundation R3) defines `my/localleader-def` via `general-create-definer` with prefix `,` and states normal/visual.
- [ ] The evil feature defines `my/localleader-set` as a **function** (`defun`, not a macro) mirroring `my/leader-set`: it binds a key string to a command under `,` in a given mode's keymap, with an optional which-key label. It is compile-safe so feature modules call the function, never the macro (F-001-class rule).
- [ ] Feature modules register localleader leaves inside `(with-eval-after-load 'init-evil (my/localleader-set 'MODE-map ...))`, so they load cleanly when `evil` is disabled.
- [ ] Org localleader binds (owned by org, notetaking R1) are present in `org-mode` — the full `,` table below.
- [ ] Typst localleader binds (owned by lang-typst, programming R7) are present in `typst-ts-mode`: `,p` and `,c` per the table below.
- [ ] Elisp localleader binds (owned by lang-elisp, programming R6) are present in `emacs-lisp-mode`: `,e`/`,b`/`,r` per the table below.
- [ ] which-key shows the localleader sub-group labels `,i`=`+insert` and `,c`=`+clock` in `org-mode`.

Org localleader (`,` in `org-mode`, owned by org):

| Key | Command |
|-----|---------|
| `,,` | `org-ctrl-c-ctrl-c` |
| `,t` | `org-todo` |
| `,s` | `org-schedule` |
| `,d` | `org-deadline` |
| `,r` | `org-refile` |
| `,a` | `org-archive-subtree` |
| `,:` | `org-set-tags-command` |
| `,p` | `org-set-property` |
| `,e` | `org-export-dispatch` |
| `,x` | `org-toggle-checkbox` |
| `,.` | `org-time-stamp` |
| `,n` | `org-narrow-to-subtree` |
| `,il` | `org-insert-link` (`+insert`) |
| `,ih` | `org-insert-heading` (`+insert`) |
| `,is` | `org-insert-subheading` (`+insert`) |
| `,it` | org table create (`+insert`) |
| `,ci` | `org-clock-in` (`+clock`) |
| `,co` | `org-clock-out` (`+clock`) |
| `,cr` | `org-clock-report` (`+clock`) |
| `,cg` | `org-clock-goto` (`+clock`) |

Typst localleader (`,` in `typst-ts-mode`, owned by lang-typst):

| Key | Command |
|-----|---------|
| `,p` | `typst-preview-mode` (MOVED off global `SPC p`, see R5/R6) |
| `,c` | compile (typst compile / eglot) |

Elisp localleader (`,` in `emacs-lisp-mode`, owned by lang-elisp):

| Key | Command |
|-----|---------|
| `,e` | `eval-defun` |
| `,b` | `eval-buffer` |
| `,r` | `eval-region` |

**Dependencies:** foundation R3 (the infra is added there). Cross-kit: notetaking
R1 (org), programming R6 (lang-elisp) & R7 (lang-typst) own their leaf sets.

### R4: Built-in global leader groups (keybinds-owned)
**Description:** The leader groups whose leaves are all built-in Emacs commands
(no third-party owner) are populated by the `keybinds` feature itself: file-ops
(the non-Telescope half of `+file/find`), the built-in half of `+buffer`, and the
`+project`, `+help`, `+toggle`, and `+quit` groups.
**Acceptance Criteria:**
- [ ] The `+file/find` file-ops leaves are bound in normal/visual/motion state per the table below (`fR`/`fD`/`fS`/`fy`).
- [ ] The `+buffer` built-in leaves are bound per the table below (`bd`/`br`/`bn`/`bp`/`bi`/`bs`).
- [ ] The `+project` leaves are bound to `project.el` (built-in) commands per the table below (`pp`/`pf`/`pb`/`pd`/`pc`).
- [ ] The `+help` leaves are bound per the table below (`hf`/`hv`/`hk`/`hm`/`ho`/`hi`).
- [ ] The `+toggle` leaves are bound per the table below (`tl`/`tw`/`tt`/`tT`); `tT` is `consult-theme` when `consult` is present, else `load-theme`.
- [ ] The `+quit` leaves are bound per the table below (`qq`/`qQ`/`qf`/`qr`).
- [ ] All leaves are registered through the compile-safe `my/leader-set` **function** inside `(with-eval-after-load 'init-evil ...)` (F-001-class rule).

File-ops (`SPC f`, keybinds — built-in; complements the Telescope cluster in R5):

| Key | Command |
|-----|---------|
| `SPC fR` | `rename-visited-file` |
| `SPC fD` | delete current file |
| `SPC fS` | `write-file` (save-as) |
| `SPC fy` | copy buffer file path |

Buffer built-ins (`SPC b`, keybinds):

| Key | Command |
|-----|---------|
| `SPC bd` | `kill-current-buffer` |
| `SPC br` | `revert-buffer` |
| `SPC bn` | `next-buffer` |
| `SPC bp` | `previous-buffer` |
| `SPC bi` | `ibuffer` |
| `SPC bs` | scratch buffer |

Project (`SPC p`, keybinds — `project.el`):

| Key | Command |
|-----|---------|
| `SPC pp` | `project-switch-project` |
| `SPC pf` | `project-find-file` |
| `SPC pb` | `project-switch-to-buffer` |
| `SPC pd` | `project-dired` |
| `SPC pc` | `project-compile` |

Help (`SPC h`, keybinds):

| Key | Command |
|-----|---------|
| `SPC hf` | `describe-function` |
| `SPC hv` | `describe-variable` |
| `SPC hk` | `describe-key` |
| `SPC hm` | `describe-mode` |
| `SPC ho` | `describe-symbol` |
| `SPC hi` | `info` |

Toggle (`SPC t`, keybinds):

| Key | Command |
|-----|---------|
| `SPC tl` | `display-line-numbers-mode` |
| `SPC tw` | `whitespace-mode` |
| `SPC tt` | `toggle-truncate-lines` |
| `SPC tT` | `consult-theme` if `consult` present, else `load-theme` |

Quit (`SPC q`, keybinds):

| Key | Command |
|-----|---------|
| `SPC qq` | `save-buffers-kill-terminal` |
| `SPC qQ` | `kill-emacs` |
| `SPC qf` | `delete-frame` |
| `SPC qr` | `restart-emacs` |

**Dependencies:** foundation R3 (leader-definer), foundation R2 (`project.el`).
Cross-kit: nix-integration R1 (`keybinds` joins the registry).

### R5: Feature self-registration conformance
**Description:** Every leaf whose command is owned by another feature is registered
**by that feature's own module** inside `(with-eval-after-load 'init-evil ...)`
using the compile-safe function (`my/leader-set` for `SPC` leaves,
`my/localleader-set` for `,` leaves), never the macro. This requirement enumerates
the per-feature registrations, including the behavior changes from the current
state.
**Acceptance Criteria:**
- [ ] completion (foundation R1) registers the Telescope cluster and adds two leaves: `ff` `project-find-file`, `fg` `consult-ripgrep`, `fb` `consult-buffer`, `ft` `consult-imenu` (all KEPT), plus `fr` `consult-recent-file` (or recentf) and `fl` `consult-line`; and `bb` `consult-buffer` under `+buffer`.
- [ ] magit (programming R3) registers `gg` `magit-status`, `gb` `magit-blame`, `gl` `magit-log-current`. CHANGE: the current single `SPC g`→`magit-status` becomes `SPC g g`.
- [ ] eglot (programming R1) registers (NEW — eglot had no leader binds): `ca` `eglot-code-actions`, `cr` `eglot-rename`, `cd` `xref-find-definitions`, `cR` `xref-find-references`, `cf` `eglot-format`, `ce` `flymake-show-buffer-diagnostics` (or `consult-flymake` when `consult` present).
- [ ] org (notetaking R1) registers (NEW): `oa` `org-agenda`, `oc` `org-capture`, `ol` `org-store-link`; and the org `,` localleader set (R3).
- [ ] org-roam (notetaking R2) registers (NEW): `nf` `org-roam-node-find`, `ni` `org-roam-node-insert`, `nc` `org-roam-capture`, `nt` `org-roam-dailies-capture-today`, `nb` `org-roam-buffer-toggle`.
- [ ] lang-typst (programming R7) registers the typst `,` localleader set (R3) and CHANGE: MOVES `typst-preview-mode` off the global `SPC p` onto localleader `,p`; the feature no longer binds global `SPC p`.
- [ ] lang-elisp (programming R6) registers the elisp `,` localleader set (R3): `,e`/`,b`/`,r`.
- [ ] dired (foundation R5) is UNCHANGED: `SPC d`→`dirvish`.
- [ ] Every one of the above registrations uses the compile-safe **function** (`my/leader-set`/`my/localleader-set`) inside `(with-eval-after-load 'init-evil ...)`, never the definer macro (F-001-class rule); each module loads cleanly with `evil` disabled.

Feature-owned leader leaves:

| Key | Command | Owner | Status |
|-----|---------|-------|--------|
| `SPC ff` | `project-find-file` | completion | KEPT |
| `SPC fg` | `consult-ripgrep` | completion | KEPT |
| `SPC fb` | `consult-buffer` | completion | KEPT |
| `SPC ft` | `consult-imenu` | completion | KEPT |
| `SPC fr` | `consult-recent-file` (or recentf) | completion | NEW |
| `SPC fl` | `consult-line` | completion | NEW |
| `SPC bb` | `consult-buffer` | completion | NEW |
| `SPC gg` | `magit-status` | magit | CHANGE (was `SPC g`) |
| `SPC gb` | `magit-blame` | magit | NEW |
| `SPC gl` | `magit-log-current` | magit | NEW |
| `SPC ca` | `eglot-code-actions` | eglot | NEW |
| `SPC cr` | `eglot-rename` | eglot | NEW |
| `SPC cd` | `xref-find-definitions` | eglot | NEW |
| `SPC cR` | `xref-find-references` | eglot | NEW |
| `SPC cf` | `eglot-format` | eglot | NEW |
| `SPC ce` | `flymake-show-buffer-diagnostics` (or `consult-flymake`) | eglot | NEW |
| `SPC oa` | `org-agenda` | org | NEW |
| `SPC oc` | `org-capture` | org | NEW |
| `SPC ol` | `org-store-link` | org | NEW |
| `SPC nf` | `org-roam-node-find` | org-roam | NEW |
| `SPC ni` | `org-roam-node-insert` | org-roam | NEW |
| `SPC nc` | `org-roam-capture` | org-roam | NEW |
| `SPC nt` | `org-roam-dailies-capture-today` | org-roam | NEW |
| `SPC nb` | `org-roam-buffer-toggle` | org-roam | NEW |
| `SPC d` | `dirvish` | dired | UNCHANGED |

**Dependencies:** foundation R3 (leader/localleader infra). Cross-kit: foundation
R1 (completion), R5 (dired); programming R1 (eglot), R3 (magit), R6 (lang-elisp),
R7 (lang-typst); notetaking R1 (org), R2 (org-roam).

### R6: Preserved behaviors + documented relocations
**Description:** The behaviors carried over from the current config and the
deliberate relocations/overrides this kit introduces, made explicit so downstream
work does not regress them or trip over the reused default keys.
**Acceptance Criteria:**
- [ ] KEPT: `;`↔`:` swap — `;`→`evil-ex`, `:`→`evil-repeat-find-char` (owned by the evil feature, foundation R3; unchanged by this kit).
- [ ] KEPT: the Telescope cluster `SPC ff/fg/fb/ft` (completion), unchanged in meaning.
- [ ] KEPT: `SPC w`→`save-buffer` — relocated from the evil feature into `keybinds` (R1) but behavior identical.
- [ ] CHANGE: `SPC q` is no longer a single quit bind; it is the `+quit` group (`qq`/`qQ`/`qf`/`qr`, R4). The evil feature's former global `SPC q`→`evil-quit` bind is REMOVED from evil (moved out; the group is owned by keybinds).
- [ ] CHANGE: `SPC g` is no longer a single `magit-status` bind; it is the `+git` group with `magit-status` at `SPC g g` (R5).
- [ ] CHANGE: `typst-preview-mode` moves off global `SPC p` onto the typst localleader `,p`; global `SPC p` becomes the `+project` group (R4/R5).
- [ ] OVERRIDE documented: `C-SPC` was `set-mark-command` — now the window prefix (R2). Acceptable for an Evil user (selection via visual state).
- [ ] OVERRIDE documented: `C-h` was the help prefix — now `windmove-left`; help relocated to `<F1>` (R2), so help is not lost.
- [ ] The evil feature's leader/localleader **infrastructure** (`my/leader-def`, `my/leader-set`, `my/localleader-def`, `my/localleader-set`) and the `;`/`:` swap remain in the evil feature; only the global `SPC w`/`SPC q` leaf binds relocate to `keybinds`.

**Dependencies:** foundation R3 (evil feature changes). Cross-kit: the CHANGES touch
completion (foundation R1), magit (programming R3), lang-typst (programming R7).

## Out of Scope
- The leader-key **infrastructure itself** — `my/leader-def`/`my/leader-set` and the
  Evil state/leader mechanics live in [foundation](cavekit-foundation.md) R3; this
  kit only *extends* it (adds `my/localleader-def`/`my/localleader-set`) and
  *relocates* the global `SPC w`/`SPC q` leaves out of evil.
- Non-keybinding feature behavior — what `magit-status`, `org-capture`, `eglot`,
  `dirvish`, etc. actually do lives in their own kits ([foundation](cavekit-foundation.md),
  [programming](cavekit-programming.md), [notetaking](cavekit-notetaking.md)); this
  kit only maps keys to those commands.
- The tmux configuration and any tmux-navigator integration — the config is
  **GUI-only**, so there is no terminal-Emacs/tmux boundary to bridge.
- The Nix registry/resolver mechanics and package installation (see
  [nix-integration](cavekit-nix-integration.md)); this kit only adds the `keybinds`
  feature to the registry with no extra package.

## Cross-References
- See also: [cavekit-foundation.md](cavekit-foundation.md) — R3 (evil) is the leader
  infra this kit builds on. **This kit ADDS `my/localleader-def`/`my/localleader-set`
  to the evil feature and MOVES the global `SPC w`/`SPC q` binds out of evil into the
  new `keybinds` feature.** R1 (completion) owns the `SPC f`/`SPC b` command leaves;
  R2 (editing) provides `which-key` and `project.el`; R5 (dired) owns `SPC d`.
- See also: [cavekit-programming.md](cavekit-programming.md) — R1 (eglot) owns the
  `+code` leaves (NEW), R3 (magit) owns `+git` (CHANGE `SPC g`→`SPC g g`), R6
  (lang-elisp) owns the elisp `,` set, R7 (lang-typst) owns the typst `,` set (MOVE
  `typst-preview-mode` off `SPC p`).
- See also: [cavekit-notetaking.md](cavekit-notetaking.md) — R1 (org) owns the
  `+org` leaves and org `,` set (NEW), R2 (org-roam) owns the `+notes` leaves (NEW).
- See also: [cavekit-nix-integration.md](cavekit-nix-integration.md) — R1: `keybinds`
  joins the feature registry (`features/keybinds.nix` + imports-list entry).

## Validation Notes
- Checkable in-sandbox (`emacs --batch` / lint / grep of the module sources): the
  elisp forms exist and lint clean; `my/localleader-set` is a `defun` (a function,
  compile-safe) alongside the `my/localleader-def` definer; each feature module
  registers its leaves via the FUNCTION (`my/leader-set`/`my/localleader-set`)
  inside `(with-eval-after-load 'init-evil ...)`; the evil feature no longer binds
  global `SPC w`/`SPC q`; lang-typst no longer binds global `SPC p`; magit binds
  `gg` not `g`.
- **F-001-class rule:** leaf registration MUST use the FUNCTION
  (`my/leader-set`/`my/localleader-set`), never the definer macro
  (`my/leader-def`/`my/localleader-def`). At a feature module's compile time the
  runtime-created macro is undefined, so a macro call would native/byte-compile to a
  plain call and fail with `invalid-function` at runtime. The functions are safe
  because `general-define-key` autoloads correctly when the function's own file is
  compiled.
- Requires a real `home-manager switch` (packages present) and a GUI frame to fully
  verify: live keybinding resolution in each state, which-key group-label display,
  `windmove` directional navigation and `C-SPC` window splits/focus, `help-char`→
  `<F1>`, and `vertico`/`consult`-backed leaves.

## Changelog
- 2026-09-15: Initial draft (keybinds domain: leader taxonomy + which-key groups,
  `C-SPC` window prefix + `C-hjkl` nav + help→F1, `,` localleader infra + per-mode
  sets, built-in global groups, feature self-registration conformance, preserved
  behaviors + relocations).
