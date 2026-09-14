;;; init-editing.el --- Editor behavior defaults -*- lexical-binding: t; -*-

;;; Commentary:
;; The editor-behavior layer on top of core-defaults: project.el, which-key, and
;; electric-pair, plus baked-in defaults mirroring the user's Neovim config
;; (2-space indent / no tabs, smartcase search, no folding, on-save niceties).

;;; Code:

(require 'use-package)

;; Indentation: 2 spaces, never tabs (nvim tabstop/shiftwidth/softtabstop=2,
;; expandtab).  These are the editing-behavior defaults; core-defaults owns
;; neutral state/isolation only.
(setq-default indent-tabs-mode nil
              tab-width 2
              standard-indent 2)

;; Smartcase search: case-insensitive unless the pattern contains an uppercase
;; character (nvim ignorecase + smartcase).
(setq case-fold-search t
      search-upper-case t)            ; upper-case char in query -> case-sensitive

;; No code folding is enabled by default (no hs-minor-mode / outline folding is
;; turned on here; folds stay off until a mode opts in).  Long lines wrap rather
;; than truncate.
(setq-default truncate-lines nil)

;; On-save niceties.
(add-hook 'before-save-hook #'delete-trailing-whitespace)
(setq require-final-newline t)

;; Keybinding hints (which-key is built into Emacs 30).
(use-package which-key
  :ensure nil
  :config (which-key-mode 1))

;; project.el is built-in; loaded on demand by its own autoloads.
(use-package project :ensure nil :defer t)

;; Auto-pair delimiters (nvim mini-pairs).
(electric-pair-mode 1)

(provide 'init-editing)
;;; init-editing.el ends here
