;;; init-helpful.el --- Richer help buffers -*- lexical-binding: t; -*-

;;; Commentary:
;; helpful upgrades the built-in help commands via COMMAND REMAPPING, so the
;; keybinds `+help' group (`SPC h f/v/k', bound to describe-*) transparently
;; resolves to the helpful-* equivalents WITHOUT this module rebinding those leaves
;; (avoids any load-order fight).  helpful loads lazily via the remapped autoloads.

;;; Code:

(require 'use-package)

(use-package helpful
  :ensure nil
  :defer t
  :init
  (global-set-key [remap describe-function] #'helpful-callable)
  (global-set-key [remap describe-variable] #'helpful-variable)
  (global-set-key [remap describe-key]      #'helpful-key)
  (global-set-key [remap describe-command]  #'helpful-command))

(provide 'init-helpful)
;;; init-helpful.el ends here
