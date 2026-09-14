;;; init-magit.el --- Git porcelain (Magit) -*- lexical-binding: t; -*-

;;; Commentary:
;; Magit, with `SPC g' -> `magit-status'.  The leader bind is registered via
;; `init-evil' only when the leader-definer is present, so this module loads
;; cleanly without evil (Magit is still usable via M-x).  Requires the git binary
;; (declared in features/magit.nix).

;;; Code:

(require 'use-package)

(use-package magit
  :ensure nil
  :defer t)

;; `magit-status' is autoloaded, so this bind does not force Magit to load.
(with-eval-after-load 'init-evil
  (my/leader-def
    "g" '(magit-status :which-key "magit")))

(provide 'init-magit)
;;; init-magit.el ends here
