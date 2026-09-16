;;; init-tempel.el --- Templates/snippets (tempel) -*- lexical-binding: t; -*-

;;; Commentary:
;; tempel template expansion, surfaced through the corfu/cape completion-at-point
;; stack.  `tempel-collection' supplies a starter template set; user templates live
;; in `templates.eld' under the Emacs config root (live-editable).

;;; Code:

(require 'use-package)

(use-package tempel
  :ensure nil
  :init
  (setq tempel-path (expand-file-name "templates.eld" user-emacs-directory))
  (defun my/tempel-setup-capf ()
    "Add `tempel-complete' to the buffer-local completion functions."
    (setq-local completion-at-point-functions
                (cons #'tempel-complete completion-at-point-functions)))
  (add-hook 'prog-mode-hook #'my/tempel-setup-capf)
  (add-hook 'text-mode-hook #'my/tempel-setup-capf)
  :bind (("M-+" . tempel-complete)
         ("M-*" . tempel-insert)))

(use-package tempel-collection
  :ensure nil
  :after tempel)

(provide 'init-tempel)
;;; init-tempel.el ends here
