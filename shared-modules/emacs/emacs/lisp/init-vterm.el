;;; init-vterm.el --- Terminal (vterm) -*- lexical-binding: t; -*-

;;; Commentary:
;; vterm terminal (C module built by the Nix package), running the user's fish
;; shell.  `SPC '` opens it.

;;; Code:

(require 'use-package)

(use-package vterm
  :ensure nil
  :defer t
  :commands (vterm vterm-other-window)   ; ensure `vterm' is a bound autoloaded command
  :config
  (let ((fish (executable-find "fish")))
    (when fish (setq vterm-shell fish))))

;; SPC ' opens a terminal, self-registered (compile-safe function, no-op w/o evil).
(with-eval-after-load 'init-evil
  (my/leader-set "'" #'vterm "terminal"))

(provide 'init-vterm)
;;; init-vterm.el ends here
