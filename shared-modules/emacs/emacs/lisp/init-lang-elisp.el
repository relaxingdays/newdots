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

;; Elisp localleader (`,' in emacs-lisp-mode; the keymap exists at startup).
(with-eval-after-load 'init-evil
  (my/localleader-set 'emacs-lisp-mode-map "e" #'eval-defun "eval-defun")
  (my/localleader-set 'emacs-lisp-mode-map "b" #'eval-buffer "eval-buffer")
  (my/localleader-set 'emacs-lisp-mode-map "r" #'eval-region "eval-region"))

(provide 'init-lang-elisp)
;;; init-lang-elisp.el ends here
