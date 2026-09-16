;;; init-olivetti.el --- Focused writing (olivetti) -*- lexical-binding: t; -*-

;;; Commentary:
;; olivetti focused-writing mode: a centered, narrowed body column.  `SPC t z'
;; toggles it (joins the +toggle group).

;;; Code:

(require 'use-package)

(use-package olivetti
  :ensure nil
  :init (setq olivetti-body-width 100))

;; SPC t z toggle, self-registered (compile-safe function, no-op without evil).
(with-eval-after-load 'init-evil
  (my/leader-set "tz" #'olivetti-mode "zen"))

(provide 'init-olivetti)
;;; init-olivetti.el ends here
