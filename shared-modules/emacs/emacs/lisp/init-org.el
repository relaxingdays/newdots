;;; init-org.el --- Org-mode base -*- lexical-binding: t; -*-

;;; Commentary:
;; The Org-mode base that org-roam and org-typst extend: capture templates, an
;; agenda source, a TODO keyword workflow, and sane display/edit defaults.  Org
;; ships with Emacs, so no package is installed.

;;; Code:

(require 'use-package)

(use-package org
  :ensure nil
  :defer t
  :init
  (setq org-directory (expand-file-name "~/org/"))
  :config
  ;; Ensure the notes directory exists so capture/agenda don't error on a fresh
  ;; machine (mirrors the org-roam feature's directory handling).
  (unless (file-directory-p org-directory)
    (make-directory org-directory t))
  (setq org-default-notes-file (expand-file-name "inbox.org" org-directory)
        org-agenda-files (list org-directory)
        org-todo-keywords
        '((sequence "TODO(t)" "NEXT(n)" "WAIT(w)" "|" "DONE(d)" "CANCELLED(c)"))
        ;; Sane display/edit defaults.
        org-startup-indented t
        org-src-tab-acts-natively t
        org-edit-src-content-indentation 0
        org-return-follows-link t
        org-catch-invisible-edits 'show-and-error)
  (setq org-capture-templates
        '(("t" "Todo" entry
           (file+headline "inbox.org" "Tasks")
           "* TODO %?\n  %U\n")
          ("n" "Note" entry
           (file+headline "inbox.org" "Notes")
           "* %?\n  %U\n"))))

(provide 'init-org)
;;; init-org.el ends here
