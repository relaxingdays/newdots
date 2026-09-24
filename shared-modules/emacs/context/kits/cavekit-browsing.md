---
created: "2026-09-16"
last_edited: "2026-09-25"
complexity: medium
---

# Cavekit: browsing

## Scope
In-Emacs web browsing built entirely on the built-in **eww** text browser, so
browsing lives inside Emacs buffers/splits/workspaces and pages can be captured
into Org without leaving the flow. Deliberately **eww-only** (no xwidget/WebKit):
eww runs no JavaScript, so it is ad-light, fast, robust (no macOS render quirks),
and — crucially — a plain-text buffer, which makes selection and org-capture
trivial. The accepted trade-off: JS web-apps (Google Docs/Classroom, etc.) are NOT
supported here and stay in an external browser.

This is a **personal** config where the concrete package/command/key mapping IS the
deliverable, so this kit names specific commands, keys, and packages by design; the
requirement tables are acceptance data.

Target: Emacs 30.2, **GUI-only**, evil + general.el, Nix-managed (emacs-overlay
`epkgs`). Delivered as one feature `browsing`: `features/browsing.nix`
(`{ enable = true; deps = [ ]; packages = epkgs: [ epkgs.link-hint ]; }`) +
`emacs/lisp/init-browsing.el` (`(provide 'init-browsing)`), registered manually in
`features/default.nix` (see [nix-integration](cavekit-nix-integration.md) R1).
Keybinds use the compile-safe `my/leader-set` FUNCTION inside
`(with-eval-after-load 'init-evil ...)` (F-001 rule). This kit also amends the `org`
feature (web capture templates + eww store-link) and the `evil` feature
(`evil-collection-mode-list` gains `eww`).

## Requirements

### R1: eww browsing
**Description:** eww is the browser; `browse-url` routes to it, search uses Kagi, and
a leader key turns the current window into eww (vterm-style same-window).
**Acceptance Criteria:**
- [ ] `features/browsing.nix` returns `{ enable = true; deps = [ ]; packages = epkgs: [ epkgs.link-hint ]; }` and is added to the `features/default.nix` imports list (nix-integration R1).
- [ ] `init-browsing` loads without error and `(provide 'init-browsing)`.
- [ ] `browse-url-browser-function` is set to `eww-browse-url` so links/URLs open in eww.
- [ ] `eww-search-prefix` is set to Kagi (`https://kagi.com/search?q=`) so a non-URL query searches Kagi.
- [ ] `SPC "` opens `eww` (prompting for a URL/query) in the **current window** (same-window, vterm-style — turns the current split into the browser), registered via the compile-safe `my/leader-set` FUNCTION inside `(with-eval-after-load 'init-evil ...)`.
- [ ] Sane reading defaults are applied (e.g. image proportion / readable behavior configured, not left at raw defaults); native eww navigation (back/forward/reload) works.
- [ ] `deps` = `[ ]`.
**Dependencies:** none. Cross-kit: [keybinds](cavekit-keybinds.md) (`SPC "` leaf). NOTE: Kagi needs a login cookie and non-JS-friendly results — flagged verify-at-runtime; if Kagi renders poorly in eww, the `eww-search-prefix` URL is swappable.

### R2: keyboard link-following (link-hint)
**Description:** `link-hint` provides avy-style letter overlays on links so links are
followed mouse-free (the eww equivalent of vim link-hints).
**Acceptance Criteria:**
- [ ] Enabled closure includes `epkgs.link-hint`.
- [ ] A convenient key in eww buffers invokes `link-hint-open-link` (letters overlay every link; typing the label follows it), registered compile-safely.
- [ ] Link-following works without the mouse in an eww buffer.
**Dependencies:** none. Cross-kit: [keybinds](cavekit-keybinds.md).

### R3: evil integration (eww)
**Description:** A tweak to the existing `evil` feature ([foundation](cavekit-foundation.md)
R3): add `eww` to `evil-collection-mode-list` so eww buffers get Evil-friendly
bindings. Not a new feature.
**Acceptance Criteria:**
- [ ] `evil-collection-mode-list` in `init-evil.el` includes `eww` (added to the existing per-mode list; foundation R3's lazy `evil-collection-init` wiring unchanged).
- [ ] eww buffers are navigable with Evil/vim keys (deferred verify — see Validation Notes).
**Dependencies:** [foundation](cavekit-foundation.md) R3 (owns the evil feature). Cross-kit: none.

### R4: capture-from-page (the goal)
**Description:** From an eww buffer, one key stores the page (URL + title) or the
selected region and fires `org-capture` into dedicated **web** templates, so you can
note/bookmark a page without leaving browsing. Because eww is text, both are native.
**Acceptance Criteria:**
- [ ] eww `org-store-link` support is available (built-in `ol-eww`/`org-eww`) so storing a link from an eww buffer captures its URL + page title.
- [ ] The `org` feature (notetaking R1) defines **web capture templates**: a "web link" template (stores the page as an entry with its link) and a "web quote" template (stores the **selected region** as a quote plus the link).
- [ ] A key in eww buffers stores the eww link and invokes `org-capture` into the web template — capturing the page (or, when a region is active, the selection as a quote) with the link populated. Registered compile-safely.
- [ ] Capture returns you to the eww buffer afterward (flow uninterrupted; ties into ui-presentation R2 capture cleanup).
**Dependencies:** [notetaking](cavekit-notetaking.md) R1 (org / org-capture — this kit adds the web templates there). Cross-kit: [ui-presentation](cavekit-ui-presentation.md) R2 (capture pane).

### R5: keybinds
**Description:** The browsing leader/eww keys, with a which-key label.
**Acceptance Criteria:**
- [ ] `SPC "` → open eww (R1). A which-key label describes it.
- [ ] In eww buffers: a key follows links via `link-hint` (R2), and a key captures the page/selection (R4). These are registered by this feature (leader leaves via `my/leader-set`; in-buffer keys in `eww-mode-map`), compile-safe, no-op without evil where a leader key is used.
- [ ] All registrations use the compile-safe FUNCTION pattern (F-001 rule).
- [ ] Where a browsing eww key (`f`/`c`) collides with an `evil-collection-eww` binding on `eww-mode-map`, the browsing feature's binding deterministically wins: because the browsing in-buffer registration is nested under `(with-eval-after-load 'init-evil ...)`, it always runs *after* evil-collection's eww setup (registered during the evil feature's own load), in both module load orders — so the override is not a race.
**Dependencies:** [keybinds](cavekit-keybinds.md) R1 (leader taxonomy), [foundation](cavekit-foundation.md) R3 (evil `my/leader-set`).

## Out of Scope
- **xwidget/WebKit** and any JavaScript-dependent rendering — explicitly excluded; JS web-apps (Google Docs/Classroom) use an external browser.
- Adblock machinery — unnecessary; eww runs no JS and is ad-light by nature.
- Bookmarks/history managers, download managers, multi-tab browser UIs — YAGNI.
- The org-capture *mechanism* and templates infrastructure (see [notetaking](cavekit-notetaking.md)); this kit only *adds* web templates + the eww capture key.
- The leader/keybind infrastructure itself (see [keybinds](cavekit-keybinds.md), [foundation](cavekit-foundation.md) R3).

## Cross-References
- See also: [cavekit-notetaking.md](cavekit-notetaking.md) — R1 (org) gains the web capture templates + eww store-link (R4).
- See also: [cavekit-foundation.md](cavekit-foundation.md) — R3 (evil) `evil-collection-mode-list` gains `eww` (R3); provides `my/leader-set`.
- See also: [cavekit-keybinds.md](cavekit-keybinds.md) — the `SPC "` leaf + which-key group (R1/R5).
- See also: [cavekit-ui-presentation.md](cavekit-ui-presentation.md) — R2 capture pane (the capture from R4 uses it).
- See also: [cavekit-nix-integration.md](cavekit-nix-integration.md) — R1 registers the `browsing` feature (`link-hint`; no binary).

## Validation Notes
- Checkable in-sandbox (`nix-instantiate` / eval, `emacs --batch`, lint, grep): `features/browsing.nix` parses + resolver toposort accepts it; `init-browsing` loads clean and `(provide ...)`s; grep confirms `browse-url-browser-function` = `eww-browse-url`, `eww-search-prefix` = Kagi, the `SPC "`→`eww` leader registration, `link-hint` in the closure + its eww binding, the eww capture key + org web templates, and `eww` in `evil-collection-mode-list`.
- Requires a real `home-manager switch` + a GUI frame to fully verify: eww opening on `SPC "`, **Kagi results rendering/logging-in acceptably in eww** (verify-at-runtime — swap the search URL if poor), `link-hint` label-following, Evil keys in eww, and the capture-from-page flow (page + selection → web template → back to eww).

## Changelog
- 2026-09-16: Initial draft (eww-only browsing: eww + Kagi search + same-window `SPC "`,
  link-hint keyboard following, evil eww integration, and capture-from-page via org web
  templates). xwidget/WebKit and adblock deliberately excluded (eww is JS-free / ad-light);
  JS web-apps stay external. Kagi-in-eww rendering flagged verify-at-runtime.

## Changes
- 2026-09-25: Added R5 acceptance criterion making the `f`/`c` vs `evil-collection-eww`
  binding precedence explicit (browsing wins deterministically via the
  `with-eval-after-load 'init-evil` nesting) — discovered during `/ck:check` inspection
  (finding: R5 precedence was implicit). Guards against a future load-order refactor
  silently regressing `f`/`c` to evil-collection defaults. No code change needed; the
  implementation already satisfies it.
