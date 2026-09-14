;;; init-dired.el --- Dirvish file manager -*- lexical-binding: t; -*-

;;; Commentary:
;; Dirvish as the dired frontend (edit-directory-as-buffer + file preview,
;; mirroring the user's Oil.nvim workflow).  `SPC d' opens Dirvish at the current
;; directory; the bind is registered via `init-evil' only when the leader-definer
;; is present, so this module loads cleanly without evil (Dirvish is still usable
;; via M-x).  `SPC d' is a leader binding, distinct from Evil's `d' operator.

;;; Code:

(require 'use-package)

(use-package dirvish
  :ensure nil
  :init (dirvish-override-dired-mode 1)
  :config
  (setq dirvish-attributes '(file-size subtree-state)))

(with-eval-after-load 'init-evil
  (my/leader-def
    "d" '(dirvish :which-key "dirvish")))

(provide 'init-dired)
;;; init-dired.el ends here
