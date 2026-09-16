;;; init-completion-extras.el --- Completion add-ons -*- lexical-binding: t; -*-

;;; Commentary:
;; embark-consult (embark<->consult glue, loaded after both) and wgrep (editable
;; grep buffers: export candidates then apply edits).  Builds on the completion
;; feature's embark/consult.

;;; Code:

(require 'use-package)

(use-package embark-consult
  :ensure nil
  :after (embark consult)
  :hook (embark-collect-mode . consult-preview-at-point-mode))

(use-package wgrep
  :ensure nil
  :defer t)

(provide 'init-completion-extras)
;;; init-completion-extras.el ends here
