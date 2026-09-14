;;; init-evil.el --- Modal editing (Evil) + shared leader-key infra -*- lexical-binding: t; -*-

;;; Commentary:
;; Vim modal editing via Evil, evil-collection (installed lazily per major mode),
;; evil-surround, and evil-commentary.  Also provides the shared leader-key
;; infrastructure: the `my/leader-def' definer (SPC in normal/visual/motion) and
;; the global `SPC w' / `SPC q' binds.
;;
;; Other features register their own leader bindings via
;;   (with-eval-after-load 'init-evil (my/leader-def "x" #'command))
;; which is load-order-independent and simply no-ops when this feature (and thus
;; `my/leader-def') is disabled.

;;; Code:

(require 'use-package)

(use-package evil
  :ensure nil
  :init
  (setq evil-want-keybinding nil        ; required before load for evil-collection
        evil-want-integration t
        evil-want-C-u-scroll t
        evil-undo-system 'undo-redo)    ; built-in linear undo/redo (Emacs 28+)
  :config
  (evil-mode 1)
  ;; Swap `;' and `:' -- `;' opens Evil ex (command line), `:' repeats last f/t.
  (define-key evil-motion-state-map (kbd ";") #'evil-ex)
  (define-key evil-motion-state-map (kbd ":") #'evil-repeat-find-char))

(use-package evil-collection
  :ensure nil
  :after evil
  :init
  ;; Only the modes actually used, keeping startup lean.
  (setq evil-collection-mode-list
        '(dired ibuffer magit corfu vertico consult embark eglot xref compile))
  :config
  ;; Lazy: install each mode's bindings when that mode's feature loads, rather
  ;; than one eager global `(evil-collection-init)'.
  (dolist (m evil-collection-mode-list)
    (let ((feat (if (consp m) (car m) m)))
      (with-eval-after-load feat
        (evil-collection-init (list m))))))

(use-package evil-surround
  :ensure nil
  :after evil
  :config (global-evil-surround-mode 1))

(use-package evil-commentary
  :ensure nil
  :after evil
  :config (evil-commentary-mode 1))

(use-package general
  :ensure nil
  :after evil
  :config
  ;; The shared leader definer other features build on.
  (general-create-definer my/leader-def
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC")
  ;; Global leader binds owned by this feature.
  (my/leader-def
    "w" '(save-buffer :which-key "save")
    "q" '(evil-quit  :which-key "quit")))

(provide 'init-evil)
;;; init-evil.el ends here
