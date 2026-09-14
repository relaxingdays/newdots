;;; init-lang-elisp.el --- Emacs Lisp editing conventions -*- lexical-binding: t; -*-

;;; Commentary:
;; Built-in Emacs Lisp editing set up to match this project's authoring style:
;; spaces (no tabs), final newline, and prettified symbols.  No LSP, no
;; third-party package, no external binary.

;;; Code:

(defun my/emacs-lisp-setup ()
  "Editing conventions for Emacs Lisp buffers in this config."
  (setq-local indent-tabs-mode nil)     ; spaces only (matches project modules)
  (setq-local mode-require-final-newline t)
  (prettify-symbols-mode 1))

(add-hook 'emacs-lisp-mode-hook #'my/emacs-lisp-setup)
(add-hook 'lisp-interaction-mode-hook #'my/emacs-lisp-setup)

(provide 'init-lang-elisp)
;;; init-lang-elisp.el ends here
