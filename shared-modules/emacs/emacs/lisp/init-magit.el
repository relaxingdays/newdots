;;; init-magit.el --- Git porcelain (Magit) -*- lexical-binding: t; -*-

;;; Commentary:
;; Magit under the `SPC g' +git group: `gg' status, `gb' blame, `gl' log.  The
;; binds are registered via `init-evil' only when the leader-definer is present,
;; so this module loads cleanly without evil (Magit is still usable via M-x).
;; Requires the git binary (declared in features/magit.nix).

;;; Code:

(require 'use-package)

(use-package magit
  :ensure nil
  :defer t)

;; Magit commands are autoloaded, so these binds do not force Magit to load.
(with-eval-after-load 'init-evil
  (my/leader-set "gg" #'magit-status "status")
  (my/leader-set "gb" #'magit-blame "blame")
  (my/leader-set "gl" #'magit-log-current "log"))

(provide 'init-magit)
;;; init-magit.el ends here
