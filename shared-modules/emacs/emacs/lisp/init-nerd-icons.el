;;; init-nerd-icons.el --- Icon glyphs -*- lexical-binding: t; -*-

;;; Commentary:
;; Nerd-font icon glyphs in marginalia (minibuffer), corfu, and dirvish.  Each
;; sub-package is loaded (and its mode enabled) via use-package `:after`/`:config`
;; so the package is required before its functions are called, regardless of load
;; order (the feature also deps completion+dired).  Requires a Nerd Font (declared
;; in features/nerd-icons.nix); without it glyphs render as boxes.

;;; Code:

(require 'use-package)

(use-package nerd-icons :ensure nil :defer t)

;; Minibuffer / marginalia annotations.  :after marginalia loads THIS package
;; (nerd-icons-completion) when marginalia loads, so its mode is defined here.
(use-package nerd-icons-completion
  :ensure nil
  :after marginalia
  :config
  (nerd-icons-completion-mode 1)
  (add-hook 'marginalia-mode-hook #'nerd-icons-completion-marginalia-setup))

;; Corfu popup icons.
(use-package nerd-icons-corfu
  :ensure nil
  :after corfu
  :config
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

;; Dirvish file icons.
(with-eval-after-load 'dirvish
  (add-to-list 'dirvish-attributes 'nerd-icons))

(provide 'init-nerd-icons)
;;; init-nerd-icons.el ends here
