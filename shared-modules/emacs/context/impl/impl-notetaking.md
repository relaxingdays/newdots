---
created: "2026-09-14"
last_edited: "2026-09-14"
---

# Impl — notetaking

Build site: context/plans/build-site-features.md

| Task | Feature | Req | Status | Files |
|------|---------|-----|--------|-------|
| T-009 | org | R1 | DONE | features/org.nix, emacs/lisp/init-org.el |
| T-016 | org-roam | R2 | DONE | features/org-roam.nix, emacs/lisp/init-org-roam.el |
| T-017 | org-typst | R3 | DONE | features/org-typst.nix, emacs/lisp/init-org-typst.el |

Notes:
- org: `~/org/`, capture (todo/note templates), agenda source, TODO workflow,
  sane src/indent defaults.
- org-roam: notes under `org-directory/roam`, DB kept in state dir (out of notes),
  `org-roam-db-autosync-mode` on first roam command; SQLite via bundled emacsql
  (Emacs 30 built-in sqlite → no standalone binary declared).
- org-typst: `ox-typst` backend registered via org; shares the `typst` compiler
  binary with programming/lang-typst — resolver dedups to a single home.packages
  entry (verified: scripts/check-resolver.sh).
- Deferred to `home-manager switch`: actual Org→Typst PDF export (needs `typst`
  on PATH), org-roam autosync against a real notes directory.
