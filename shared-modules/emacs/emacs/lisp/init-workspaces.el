;;; init-workspaces.el --- Per-project workspaces -*- lexical-binding: t; -*-

;;; Commentary:
;; tabspaces over the built-in tab-bar: each workspace is a tab with its own
;; buffer list.  Under the `C-SPC' window prefix (my/window-map, owned by the
;; keybinds feature): `s' switch/create session, `c' new tab, `r' rename.  (Close
;; a pane with `C-SPC x'.)  The switch-or-create picker reads a name via
;; completing-read, so it flows through vertico/orderless (arrow-nav + type-to-filter).

;;; Code:

(require 'use-package)

(use-package tabspaces
  :ensure nil
  :init
  (setq tabspaces-use-filtered-buffers-as-default t
        tabspaces-default-tab "default")
  :hook (after-init . tabspaces-mode))

(tab-bar-mode 1)

;; C-SPC s / c / r on the window-management prefix (owned by keybinds).
;; (Closing a pane is C-SPC x = delete-window, from the keybinds feature.)
(with-eval-after-load 'init-keybinds
  (define-key my/window-map (kbd "s") #'tabspaces-switch-or-create-workspace) ; switch/create session
  (define-key my/window-map (kbd "c") #'tab-bar-new-tab)                       ; create new tab
  (define-key my/window-map (kbd "r") #'tab-bar-rename-tab))                    ; rename

(provide 'init-workspaces)
;;; init-workspaces.el ends here
