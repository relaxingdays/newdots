;;; init-evil.el --- Modal editing (Evil) + shared leader-key infra -*- lexical-binding: t; -*-

;;; Commentary:
;; Vim modal editing via Evil, evil-collection (installed lazily per major mode),
;; evil-surround, and evil-commentary.  Also provides the shared keybinding
;; infrastructure used across the config:
;;   - `my/leader-def'  / `my/leader-set'       -- SPC leader (normal/visual/motion)
;;   - `my/localleader-def' / `my/localleader-set' -- `,' localleader (per major mode)
;; and the `;'/`:' swap.  The actual leader/localleader leaves live in the
;; `keybinds' feature and in each feature's own module.
;;
;; Other features register bindings via the compile-safe FUNCTIONS inside
;;   (with-eval-after-load 'init-evil (my/leader-set "x" #'command))
;; which is load-order-independent and simply no-ops when this feature is
;; disabled.  Never call the `*-def' MACROS from another module (see below).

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
        '(dired ibuffer magit corfu vertico consult embark eglot xref compile
          org org-agenda eww))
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
  ;; Interactive/advanced definers.  NOTE: these are MACROS created at runtime,
  ;; so other feature modules must NOT call them from their (compiled) code -- at
  ;; their compile time the macro is undefined, so the compiler would emit a plain
  ;; call and native/byte-compiled code would hit `invalid-function' at runtime.
  ;; Feature modules use the `*-set' FUNCTIONS below instead.
  (general-create-definer my/leader-def
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC")
  (general-create-definer my/localleader-def
    :states '(normal visual)
    :prefix ",")
  ;; The shared, compile-safe API other features use to register keys.  These are
  ;; functions, so callers need nothing defined at their compile time;
  ;; `general-define-key' is an autoloaded macro, so it expands correctly when
  ;; THIS file is compiled (general autoloads during compilation).
  (defun my/leader-set (key command &optional which-key)
    "Bind KEY (a string like \"ff\") to COMMAND under the SPC leader.
WHICH-KEY, when non-nil, is the which-key label string."
    (general-define-key
     :states '(normal visual motion)
     :keymaps 'override
     :prefix "SPC"
     key (if which-key (list command :which-key which-key) command)))
  (defun my/localleader-set (keymap key command &optional which-key)
    "Bind KEY to COMMAND under the `,' localleader in KEYMAP (a mode-map symbol).
WHICH-KEY, when non-nil, is the which-key label string.  Callers should wrap this
in the owning mode's `with-eval-after-load' so KEYMAP exists when it runs."
    (general-define-key
     :states '(normal visual)
     :keymaps keymap
     :prefix ","
     key (if which-key (list command :which-key which-key) command))))
;; NOTE: the global `SPC w'/`SPC q' leaves now live in the `keybinds' feature
;; (init-keybinds.el); this feature owns only the leader/localleader infra.

(provide 'init-evil)
;;; init-evil.el ends here
