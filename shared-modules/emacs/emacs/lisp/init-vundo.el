;;; init-vundo.el --- Visual undo tree -*- lexical-binding: t; -*-

;;; Commentary:
;; vundo visualizes Emacs's built-in undo history as a tree (no undo-tree package).
;; `SPC u' opens it.

;;; Code:

(require 'use-package)

(use-package vundo :ensure nil :defer t)

;; SPC u, self-registered (compile-safe function, no-op without evil).
(with-eval-after-load 'init-evil
  (my/leader-set "u" #'vundo "undo-tree"))

(provide 'init-vundo)
;;; init-vundo.el ends here
