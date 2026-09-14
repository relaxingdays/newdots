;;; init-org-typst.el --- Org export via Typst (ox-typst) -*- lexical-binding: t; -*-

;;; Commentary:
;; ox-typst registers a Typst export backend so `org-export-dispatch' can produce
;; Typst / Typst-to-PDF output instead of going through LaTeX.  Loads with org and
;; registers the backend.  The typst compiler binary is declared in
;; features/org-typst.nix (shared with programming/lang-typst, deduplicated by the
;; resolver).  Depends on org.

;;; Code:

(require 'use-package)

(use-package ox-typst
  :ensure nil
  :after org)

(provide 'init-org-typst)
;;; init-org-typst.el ends here
