;;; init-nerd-icons.el --- Icon glyphs -*- lexical-binding: t; -*-

;;; Commentary:
;; Nerd-font icon glyphs in marginalia (minibuffer), corfu, and dirvish.  Each
;; integration is wired inside a `with-eval-after-load' of the owning package so
;; this module never errors on load order (the feature also deps completion+dired).
;; Requires a Nerd Font (declared in features/nerd-icons.nix); without it glyphs
;; render as boxes.

;;; Code:

(require 'use-package)

(use-package nerd-icons :ensure nil :defer t)

;; Minibuffer / marginalia annotations.
(with-eval-after-load 'marginalia
  (nerd-icons-completion-mode 1)
  (add-hook 'marginalia-mode-hook #'nerd-icons-completion-marginalia-setup))

;; Corfu popup icons.
(with-eval-after-load 'corfu
  (require 'nerd-icons-corfu)
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

;; Dirvish file icons.
(with-eval-after-load 'dirvish
  (add-to-list 'dirvish-attributes 'nerd-icons))

(provide 'init-nerd-icons)
;;; init-nerd-icons.el ends here
