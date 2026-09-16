;;; init-typography.el --- Fonts -*- lexical-binding: t; -*-

;;; Commentary:
;; Base fonts: JetBrains Mono for `default'/`fixed-pitch' at ~14pt, a modest
;; line-spacing, and NO ligatures (no composition mode is enabled).  A
;; proportional font backs `variable-pitch' for prose (used by org-modern, R2).
;; GUI-only; applies to the initial frame and to frames created later (daemon-safe).

;;; Code:

(defvar my/mono-font "JetBrains Mono"
  "Monospace family for `default' and `fixed-pitch'.")
(defvar my/mono-height 140
  "Face height (~14pt) for the monospace faces.")
(defvar my/prose-font "Helvetica Neue"
  "Proportional family for `variable-pitch' (prose).  Tweak to taste.")

(defun my/apply-fonts (&optional frame)
  "Apply the configured fonts to FRAME (nil = current), on graphical frames only."
  (when (display-graphic-p frame)
    (set-face-attribute 'default frame       :family my/mono-font  :height my/mono-height)
    (set-face-attribute 'fixed-pitch frame    :family my/mono-font  :height my/mono-height)
    (set-face-attribute 'variable-pitch frame :family my/prose-font :height my/mono-height)))

(my/apply-fonts)
(add-hook 'after-make-frame-functions #'my/apply-fonts)

;; Set the frame `font' too, so NEW frames — including `display-buffer'
;; child-frames / floating panes — render in JetBrains Mono.  Setting only the
;; `default' face is not inherited by child-frames (they take the frame font).
(let ((spec (format "%s-%d" my/mono-font (/ my/mono-height 10))))
  (setq default-frame-alist
        (cons (cons 'font spec)
              (assq-delete-all 'font (copy-sequence default-frame-alist)))))

;; Modest line-spacing.  Ligatures are intentionally left OFF (no ligature or
;; composition mode is enabled anywhere).
(setq-default line-spacing 0.1)

(provide 'init-typography)
;;; init-typography.el ends here
