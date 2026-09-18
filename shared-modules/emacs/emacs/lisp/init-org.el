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
  ;; ol-eww registers an Org store-link handler for eww pages (URL + title), used
  ;; by the browsing feature's capture-from-page (cavekit-browsing.md R4).
  (require 'ol-eww nil t)
  (setq org-capture-templates
        '(("t" "Todo" entry
           (file+headline "inbox.org" "Tasks")
           "* TODO %?\n  %U\n")
          ("n" "Note" entry
           (file+headline "inbox.org" "Notes")
           "* %?\n  %U\n")
          ;; Web capture (browsing R4): store an eww page as a link entry, or the
          ;; selected region as a quote.  `%a' = stored eww link, `%i' = region.
          ("w" "Web")
          ("wl" "Web link" entry
           (file+headline "inbox.org" "Web")
           "* %a %?\n  %U\n")
          ("wq" "Web quote" entry
           (file+headline "inbox.org" "Web")
           "* %? :quote:\n  #+begin_quote\n  %i\n  #+end_quote\n  %a\n  %U\n"))))

;; Leader entry points (+org) and the org `,' localleader.  The localleader set
;; is wrapped so `org-mode-map' exists; both no-op cleanly when evil is disabled.
(with-eval-after-load 'init-evil
  (my/leader-set "oa" #'org-agenda "agenda")
  (my/leader-set "oc" #'org-capture "capture")
  (my/leader-set "ol" #'org-store-link "store-link")
  (with-eval-after-load 'org
    ;; Core.
    (my/localleader-set 'org-mode-map "," #'org-ctrl-c-ctrl-c "C-c C-c")
    (my/localleader-set 'org-mode-map "t" #'org-todo "todo")
    (my/localleader-set 'org-mode-map "s" #'org-schedule "schedule")
    (my/localleader-set 'org-mode-map "d" #'org-deadline "deadline")
    (my/localleader-set 'org-mode-map "r" #'org-refile "refile")
    (my/localleader-set 'org-mode-map "a" #'org-archive-subtree "archive")
    (my/localleader-set 'org-mode-map ":" #'org-set-tags-command "tags")
    (my/localleader-set 'org-mode-map "p" #'org-set-property "property")
    (my/localleader-set 'org-mode-map "e" #'org-export-dispatch "export")
    (my/localleader-set 'org-mode-map "x" #'org-toggle-checkbox "checkbox")
    (my/localleader-set 'org-mode-map "." #'org-time-stamp "timestamp")
    (my/localleader-set 'org-mode-map "n" #'org-narrow-to-subtree "narrow")
    ;; +insert.
    (my/localleader-set 'org-mode-map "il" #'org-insert-link "link")
    (my/localleader-set 'org-mode-map "ih" #'org-insert-heading "heading")
    (my/localleader-set 'org-mode-map "is" #'org-insert-subheading "subheading")
    (my/localleader-set 'org-mode-map "it" #'org-table-create "table")
    ;; +clock.
    (my/localleader-set 'org-mode-map "ci" #'org-clock-in "clock-in")
    (my/localleader-set 'org-mode-map "co" #'org-clock-out "clock-out")
    (my/localleader-set 'org-mode-map "cr" #'org-clock-report "report")
    (my/localleader-set 'org-mode-map "cg" #'org-clock-goto "goto")))

;; org localleader sub-group labels.
(with-eval-after-load 'which-key
  (which-key-add-key-based-replacements
    ", i" "+insert"
    ", c" "+clock"))

;; Preload org-capture on idle so the FIRST `SPC o c' is snappy (org isn't loaded
;; lazily on first capture).  On idle, not eager, so startup stays fast.
(run-with-idle-timer 1.5 nil (lambda () (require 'org-capture nil t)))

(provide 'init-org)
;;; init-org.el ends here
