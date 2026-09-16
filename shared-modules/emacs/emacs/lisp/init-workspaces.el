;;; init-workspaces.el --- Per-project workspaces -*- lexical-binding: t; -*-

;;; Commentary:
;; tabspaces over the built-in tab-bar: each workspace is a tab with its own
;; buffer list.  Switch/create, close, and rename are bound under the `C-SPC'
;; window prefix (my/window-map, owned by the keybinds feature).  The switch-or-
;; create picker reads a name via completing-read, so it flows through
;; vertico/orderless (arrow-nav + type-to-filter).

;;; Code:

(require 'use-package)

(use-package tabspaces
  :ensure nil
  :init
  (setq tabspaces-use-filtered-buffers-as-default t
        tabspaces-default-tab "default")
  :hook (after-init . tabspaces-mode))

(tab-bar-mode 1)

;; C-SPC S / K / r on the window-management prefix (owned by keybinds).
(with-eval-after-load 'init-keybinds
  (define-key my/window-map (kbd "S") #'tabspaces-switch-or-create-workspace)
  (define-key my/window-map (kbd "K") #'tabspaces-close-workspace)
  (define-key my/window-map (kbd "r") #'tab-bar-rename-tab))

(provide 'init-workspaces)
;;; init-workspaces.el ends here
