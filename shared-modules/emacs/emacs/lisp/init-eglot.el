;;; init-eglot.el --- LSP client (Eglot) base -*- lexical-binding: t; -*-

;;; Commentary:
;; Eglot is built into Emacs 29+.  This module configures the shared LSP
;; substrate: it routes Eglot's completions through the corfu/cape stack (via
;; capf) and sets sane session defaults, and owns the `SPC c' +code leader group.
;; Per-language auto-start hooks (`eglot-ensure') and server programs live in the
;; lang-* features (lang-nix, lang-typst), which depend on this feature.

;;; Code:

(require 'use-package)

(use-package eglot
  :ensure nil
  :defer t
  :config
  (setq eglot-autoshutdown t                 ; stop a server when its last buffer closes
        eglot-extend-to-xref t)
  ;; Use orderless matching for Eglot's capf so its completions flow through the
  ;; same corfu/cape UI as everything else (no separate completion UI).
  (setq completion-category-overrides
        (append completion-category-overrides
                '((eglot (styles orderless basic))
                  (eglot-capf (styles orderless basic))))))

;; +code leader group.  xref/flymake are built-in; the eglot commands are used in
;; buffers where eglot is already running.  No-ops without evil.
(with-eval-after-load 'init-evil
  (my/leader-set "ca" #'eglot-code-actions "action")
  (my/leader-set "cr" #'eglot-rename "rename")
  (my/leader-set "cd" #'xref-find-definitions "definition")
  (my/leader-set "cR" #'xref-find-references "references")
  (my/leader-set "cf" #'eglot-format "format")
  (my/leader-set "ce" #'flymake-show-buffer-diagnostics "errors"))

(provide 'init-eglot)
;;; init-eglot.el ends here
