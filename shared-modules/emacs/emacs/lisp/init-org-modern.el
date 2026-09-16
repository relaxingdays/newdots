;;; init-org-modern.el --- Org visual treatment -*- lexical-binding: t; -*-

;;; Commentary:
;; org-modern prettification (headings, bullets, tables, tags, blocks) with
;; hidden emphasis markers and scaled headings, plus variable-pitch prose: Org
;; text is proportional while code blocks, inline code, and tables stay
;; monospace (they inherit `fixed-pitch').

;;; Code:

(require 'use-package)

(use-package org-modern
  :ensure nil
  :init (setq org-hide-emphasis-markers t)
  :hook (org-mode . org-modern-mode))

;; Proportional prose in Org buffers.
(add-hook 'org-mode-hook #'variable-pitch-mode)

;; ...but keep org-capture buffers monospace (quick entry, not prose).  This runs
;; after `org-mode-hook' (which turned variable-pitch on), so it wins.
(defun my/org-capture-monospace ()
  "Disable `variable-pitch-mode' in the capture buffer (render in JetBrains Mono)."
  (variable-pitch-mode -1))
(add-hook 'org-capture-mode-hook #'my/org-capture-monospace)

(with-eval-after-load 'org
  ;; Keep code / tables / structural bits monospace under variable-pitch-mode.
  (dolist (face '(org-block org-block-begin-line org-block-end-line
                  org-code org-verbatim org-table org-formula
                  org-meta-line org-checkbox org-drawer org-property-value
                  org-special-keyword))
    (set-face-attribute face nil :inherit 'fixed-pitch))
  ;; Scaled headings.
  (dolist (spec '((org-document-title . 1.5)
                  (org-level-1 . 1.3)
                  (org-level-2 . 1.2)
                  (org-level-3 . 1.1)))
    (set-face-attribute (car spec) nil :height (cdr spec) :weight 'semibold)))

(provide 'init-org-modern)
;;; init-org-modern.el ends here
