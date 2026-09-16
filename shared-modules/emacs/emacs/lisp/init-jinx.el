;;; init-jinx.el --- Spell-checking (jinx) -*- lexical-binding: t; -*-

;;; Commentary:
;; jinx spell-checking, enabled in prose buffers (text/org/typst).  `SPC t s'
;; toggles it (joins the +toggle group); `jinx-correct' stays on its default `M-$'.
;; The enchant library + en_US dictionary are declared in features/jinx.nix.

;;; Code:

(require 'use-package)

(use-package jinx
  :ensure nil
  :hook ((text-mode      . jinx-mode)
         (org-mode       . jinx-mode)
         (typst-ts-mode  . jinx-mode)))

;; SPC t s toggle, self-registered (compile-safe function, no-op without evil).
(with-eval-after-load 'init-evil
  (my/leader-set "ts" #'jinx-mode "spell"))

(provide 'init-jinx)
;;; init-jinx.el ends here
