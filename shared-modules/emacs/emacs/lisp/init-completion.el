;;; init-completion.el --- Completion stack -*- lexical-binding: t; -*-

;;; Commentary:
;; The composable completion stack: vertico (vertical minibuffer), orderless
;; (space-separated fuzzy matching), marginalia (annotations), consult (commands
;; with live preview), corfu + cape (in-buffer popup), embark (act on candidate),
;; and vertico-posframe (floating centered palette in GUI; normal minibuffer on
;; a TTY).
;;
;; The project-navigation leader keys (SPC ff/fg/fb/ft) and the ripgrep runtime
;; dependency are added by T-010 at the bottom of this file.

;;; Code:

(require 'use-package)

(use-package vertico
  :ensure nil
  :init (vertico-mode 1))

(use-package orderless
  :ensure nil
  :init
  (setq completion-styles '(orderless basic)
        completion-category-defaults nil
        completion-category-overrides '((file (styles partial-completion)))))

(use-package marginalia
  :ensure nil
  :init (marginalia-mode 1))

(use-package corfu
  :ensure nil
  :init
  (setq corfu-auto t
        corfu-cycle t
        corfu-auto-prefix 2)
  (global-corfu-mode 1))

(use-package cape
  :ensure nil
  :init
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file))

(use-package consult
  :ensure nil
  :defer t)

(use-package embark
  :ensure nil
  :bind (("C-." . embark-act)))

(use-package vertico-posframe
  :ensure nil
  :after vertico
  :init (setq vertico-posframe-poshandler #'posframe-poshandler-frame-center)
  :config
  ;; Floating centered palette in GUI frames only; on a TTY posframe is
  ;; unsupported, so Vertico falls back to the normal minibuffer automatically.
  (when (display-graphic-p)
    (vertico-posframe-mode 1)))

(provide 'init-completion)
;;; init-completion.el ends here
