;;; init-org-roam.el --- Networked notes (org-roam) -*- lexical-binding: t; -*-

;;; Commentary:
;; org-roam for SQLite-backed backlinks, node graph, capture, and dailies.  Notes
;; live under `org-directory'/roam; the database is kept out of the notes tree in
;; the state directory.  Loads on first org-roam command, then keeps the database
;; in sync via `org-roam-db-autosync-mode'.  Depends on org.

;;; Code:

(require 'use-package)

(use-package org-roam
  :ensure nil
  :init
  (setq org-roam-directory (expand-file-name "roam" org-directory)
        org-roam-db-location (expand-file-name "org-roam.db" my/state-directory))
  :commands (org-roam-node-find
             org-roam-node-insert
             org-roam-capture
             org-roam-buffer-toggle
             org-roam-dailies-capture-today)
  :config
  (unless (file-directory-p org-roam-directory)
    (make-directory org-roam-directory t))
  (org-roam-db-autosync-mode 1))

;; +notes leader group.  The org-roam commands are autoloaded (`:commands' above),
;; so these binds do not force org-roam to load.  No-ops without evil.
(with-eval-after-load 'init-evil
  (my/leader-set "nf" #'org-roam-node-find "find")
  (my/leader-set "ni" #'org-roam-node-insert "insert")
  (my/leader-set "nc" #'org-roam-capture "capture")
  (my/leader-set "nt" #'org-roam-dailies-capture-today "today")
  (my/leader-set "nb" #'org-roam-buffer-toggle "backlinks"))

(provide 'init-org-roam)
;;; init-org-roam.el ends here
