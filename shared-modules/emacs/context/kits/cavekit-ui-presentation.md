---
created: "2026-09-16"
last_edited: "2026-09-16"
complexity: medium
---

# Cavekit: ui-presentation

## Scope
How transient UI buffers are *presented* — window placement and framing — for the
config's key surfaces: the org-capture buffer, help/doc buffers, magit-status, the
vterm terminal, and assorted result popups (compilation, messages, embark, grep,
xref). The mechanism is the built-in `display-buffer-alist` (plus
`display-buffer-in-child-frame`, `display-buffer-in-side-window`, and same-window
display), with two `with-eval-after-load` tweaks. **GUI-only.**

This is a **personal** config where the concrete buffer→display mapping IS the
deliverable, so this kit names specific buffers, commands, and functions by design;
the requirement tables are acceptance data.

Target: Emacs 30.2, **GUI-only**, Nix-managed (emacs-overlay `epkgs`). Delivered as
ONE new feature `ui-popups`: `features/ui-popups.nix`
(`{ enable = true; deps = [ ]; packages = epkgs: [ ]; }` — **zero new packages**,
everything is built-in) + `emacs/lisp/init-ui-popups.el` (ending in
`(provide 'init-ui-popups)`), registered manually in `features/default.nix` (see
[nix-integration](cavekit-nix-integration.md) R1). No `popper`. This feature routes
buffers only; it does NOT own the features/commands themselves (org, magit, vterm,
embark live in their own kits) nor any leader/window keybind (those live in
[keybinds](cavekit-keybinds.md)).

## Requirements

### R1: ui-popups feature + display framework
**Description:** The `ui-popups` feature exists and establishes `display-buffer-alist`
as the single mechanism for all the presentation rules below. No third-party package.
**Acceptance Criteria:**
- [ ] `features/ui-popups.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ ]; }` (no `binaries`) and is added to the `features/default.nix` imports list (nix-integration R1).
- [ ] `init-ui-popups` loads without error and `(provide 'init-ui-popups)`.
- [ ] Every presentation rule is added to the built-in `display-buffer-alist` (no `popper` or other package is installed or required).
- [ ] GUI-only: child-frame rules apply in a graphical frame; on a TTY they degrade to a normal window rather than erroring.
- [ ] `deps` = `[ ]`.
**Dependencies:** none. Cross-kit: [nix-integration](cavekit-nix-integration.md) R1 (registry).

### R2: org-capture → centered floating pane (child-frame)
**Description:** The org-capture buffer and the template-selection buffer float as a
clean zellij-style pane: a centered, **undecorated**, **bordered** child-frame — not a
detached OS window, not a split. (Only capture floats; help stays a side split, R3;
results stay bottom splits, R6.)
**Acceptance Criteria:**
- [ ] A `display-buffer-alist` entry matching the capture buffer (`"\\`CAPTURE-"`) and the template menu (`"\\*Org Select\\*"`) uses `display-buffer-in-child-frame`.
- [ ] The child-frame is **undecorated** (`(undecorated . t)` — no title bar; reads as a floating pane, not a window) and **bordered** with a ~2px border colored Catppuccin mauve (`child-frame-border-width` ~2 + the `child-frame-border` face set to the mauve accent).
- [ ] The pane is sized ~80×18 and centered over the parent frame.
- [ ] The pane has **no tab-bar** at the top: `(tab-bar-lines . 0)` is in the child-frame parameters so the global `tab-bar-mode` does not draw a tab-bar inside the floating pane.
- [ ] Invoking `SPC o c` (org-capture) shows the capture buffer as this centered floating pane in a GUI frame; the underlying windows are not split or resized.
- [ ] When the capture **finalizes** (`C-c C-c` finalize or `C-c C-k` abort), the capture child-frame is **torn down** — no leftover pane/frame with a stale buffer is left behind in the center (e.g. `org-capture-after-finalize-hook` deletes the child-frame created for the capture buffer). The parent frame's window layout is unchanged.
- [ ] After deleting the child-frame, the **parent frame is refocused and redrawn** so the pane disappears **immediately** — not only after a window-manager focus change (alt-tab away and back). (On macOS, deleting the focused child-frame otherwise leaves a ghost until the WM repaints.)
- [ ] On a TTY (no child-frame support) the capture buffer falls back to a normal window without error.
**Dependencies:** none (rule only). Cross-kit: [notetaking](cavekit-notetaking.md) R1 (org-capture); [keybinds](cavekit-keybinds.md) (`SPC o c`); [visuals](cavekit-visuals.md) R1 (the mauve accent matches the theme).

### R3: Help / docs → right side window
**Description:** Help output opens in a reusable right side window so the source
stays visible on the left.
**Acceptance Criteria:**
- [ ] `display-buffer-alist` entries for `*Help*`/`help-mode` and `helpful-mode` (the `helpful-*` buffers) use `display-buffer-in-side-window` with `(side . right)` and `window-width` ~80.
- [ ] A `slot` (and side-window reuse) is set so repeated help/describe calls reuse the same right panel rather than stacking new windows.
- [ ] Opening `SPC h f`/`SPC h v`/`SPC h k` (describe-*, upgraded to helpful via polish R2) shows the doc buffer in the right side window; the source window is not replaced.
**Dependencies:** none (rule only). Cross-kit: [polish](cavekit-polish.md) R2 (helpful); [keybinds](cavekit-keybinds.md) R4 (`+help` group).

### R4: magit-status → full-frame
**Description:** `magit-status` fills the whole frame and restores the prior window
layout when dismissed.
**Acceptance Criteria:**
- [ ] `magit-display-buffer-function` is set to `magit-display-buffer-fullframe-status-v1`, inside `(with-eval-after-load 'magit ...)` so it no-ops cleanly when magit is disabled.
- [ ] `SPC g g` (magit-status) fills the whole frame; quitting magit (`q`) restores the previous window configuration.
**Dependencies:** none (rule only). Cross-kit: [programming](cavekit-programming.md) R3 (magit); [keybinds](cavekit-keybinds.md) (`SPC g g`).

### R5: vterm → current window becomes the terminal
**Description:** Opening vterm turns the current window into the terminal (same-window
display), not a popup or split.
**Acceptance Criteria:**
- [ ] A `display-buffer-alist` entry matching the vterm buffer (`"\\*vterm\\*"`) forces same-window display (e.g. `display-buffer-same-window` with `(inhibit-same-window . nil)`).
- [ ] `SPC '` (vterm) replaces the current window's buffer with vterm rather than splitting or popping a new window.
**Dependencies:** none (rule only). Cross-kit: [tooling](cavekit-tooling.md) R1 (vterm — owns the `SPC '` leaf; this kit only sets the display rule).

### R6: Result buffers → bottom popups
**Description:** Compilation, messages/warnings, embark result buffers, and grep/xref
results dock as bottom popups that don't steal focus and are dismissable with `q`.
**Acceptance Criteria:**
- [ ] `display-buffer-alist` entries match `*compilation*` (`compilation-mode`), `*Messages*`, `*Warnings*`, the embark buffers (`*Embark Collect*`/`*Embark Export*`), and grep/ripgrep/xref result buffers (`*grep*`/`*rg*`/`*xref*`), placing them at the bottom (`display-buffer-at-bottom` or a bottom side window) with `window-height` ~0.3.
- [ ] The bottom popups do not steal focus where the producing command allows it (point stays in the original window for non-interactive results such as compilation/messages); interactive ones (grep/embark/xref) may select as usual.
- [ ] Each popup is dismissable with `q` (provided by the buffers' own major modes; this kit does not rebind `q`).
**Dependencies:** none (rule only). Cross-kit: [programming](cavekit-programming.md) R1 (compilation/flymake/xref); [polish](cavekit-polish.md) R4 (embark-collect/export, grep/wgrep); [foundation](cavekit-foundation.md) R1 (consult).

## Out of Scope
- The features, packages, and commands being routed — org/org-capture, magit, vterm,
  embark/consult, help/helpful live in their own kits ([notetaking](cavekit-notetaking.md),
  [programming](cavekit-programming.md), [tooling](cavekit-tooling.md),
  [polish](cavekit-polish.md)); this kit only controls **where their buffers appear**.
- Themes, fonts, modeline, icons, spacing (appearance/nerd-icons/etc.).
- `popper` and any popup-toggle/cycle layer — explicitly dropped; dismissal is the
  buffers' own `q`/`C-g`.
- The leader/window keybindings themselves (see [keybinds](cavekit-keybinds.md));
  this kit references keys only to describe which command surfaces each buffer.

## Cross-References
- See also: [cavekit-notetaking.md](cavekit-notetaking.md) — R1 org-capture buffer routed to a child-frame (R2).
- See also: [cavekit-programming.md](cavekit-programming.md) — R3 magit full-frame (R4); R1 compilation/flymake/xref bottom popups (R6).
- See also: [cavekit-tooling.md](cavekit-tooling.md) — R1 vterm same-window display (R5).
- See also: [cavekit-polish.md](cavekit-polish.md) — R2 helpful buffers to the side window (R3); R4 embark/wgrep result buffers to bottom popups (R6).
- See also: [cavekit-keybinds.md](cavekit-keybinds.md) — the commands (`SPC o c`, `SPC g g`, `SPC '`, `SPC h *`) whose buffers these rules place.
- See also: [cavekit-nix-integration.md](cavekit-nix-integration.md) — R1 registers the `ui-popups` feature (no package, no binary).

## Validation Notes
- Checkable in-sandbox (`nix-instantiate` / eval, `emacs --batch`, lint, grep): `features/ui-popups.nix` parses and the resolver toposort accepts `deps = [ ]`; `init-ui-popups` batch-loads clean and `(provide ...)`s — it only mutates `display-buffer-alist` and sets `magit-display-buffer-function` inside `with-eval-after-load`, all built-in symbols, so it loads with no third-party package present; grep confirms the alist entries (capture child-frame, help side window, vterm same-window, bottom-popup entries) and the magit full-frame function assignment exist.
- No F-001 concern: this feature registers no leader-key macros (it only edits `display-buffer-alist` and a magit variable).
- Requires a real `home-manager switch` + a GUI frame to fully verify: the centered child-frame for capture (R2), the right side-window reuse for help (R3), magit filling/restoring the frame (R4), vterm taking over the current window (R5), and the bottom popups' docking + no-focus-steal (R6).

## Changelog
- 2026-09-16: Initial draft (ui-popups feature: org-capture child-frame, help side
  window, magit full-frame, vterm same-window, result bottom popups). Resolved
  ambiguities: capture matched by `\`CAPTURE-` + `*Org Select*`; help by
  `*Help*`/`help-mode`/`helpful-mode`; vterm by `*vterm*`; bottom popups height
  `~0.3`; no-focus-steal is best-effort (honored for compilation/messages, interactive
  results select as usual); child-frame params centered fixed-size. No `popper`.
- 2026-09-16: R2 polished — the capture child-frame is now **undecorated + 2px mauve
  border + centered + ~80×18** (a clean zellij-style floating pane, not a decorated
  window). Only capture floats; R3 (help side split) and R6 (result bottom splits) are
  unchanged. The mauve border matches [visuals](cavekit-visuals.md) R1.
