;;; init-ui-popups.el --- Transient UI window placement -*- lexical-binding: t; -*-

;;; Commentary:
;; How transient buffers are presented, via the built-in `display-buffer-alist'
;; (no popper, no package):
;;   - org-capture buffer + template menu -> centered child-frame (GUI)
;;   - Help / helpful / describe-* -> reusable right side window (~80w)
;;   - magit-status -> fills the whole frame (restores layout on quit)
;;   - vterm -> takes over the current window (same-window)
;;   - compilation / messages / warnings / embark / grep / xref -> bottom popup (~30%)
;; This feature routes buffers only; it owns no commands or keybinds.  GUI-only:
;; child-frame rules degrade to a normal window on a TTY.

;;; Code:

;; Capture pane border color (Catppuccin mauve).
(when (facep 'child-frame-border)
  (set-face-background 'child-frame-border "#cba6f7"))

;; Rules added idempotently (add-to-list is reload-safe).
(dolist (rule
         `( ;; org-capture: centered, undecorated, bordered floating pane (zellij-style).
           (,(rx (or (seq bos "CAPTURE-") "*Org Select*"))
            (display-buffer-in-child-frame)
            (child-frame-parameters . ((undecorated . t)
                                       (width . 80) (height . 18)
                                       (left . 0.5) (top . 0.4)
                                       (minibuffer . nil)
                                       (child-frame-border-width . 2)
                                       (vertical-scroll-bars . nil)
                                       (horizontal-scroll-bars . nil))))
           ;; Help / helpful / describe-*: reusable right side window.
           ((or "\\*Help\\*" "\\*helpful"
                (derived-mode . help-mode)
                (derived-mode . helpful-mode))
            (display-buffer-in-side-window)
            (side . right) (slot . 0) (window-width . 80)
            (window-parameters . ((no-delete-other-windows . t))))
           ;; vterm: take over the current window.
           ("\\*vterm\\*"
            (display-buffer-same-window))
           ;; Result buffers: bottom popup, ~30%, dismiss with q (mode-provided).
           ((or "\\*compilation\\*" "\\*Compile-Log\\*"
                "\\*Messages\\*" "\\*Warnings\\*"
                "\\*Embark Collect" "\\*Embark Export"
                "\\*grep\\*" "\\*rg\\*" "\\*xref\\*")
            (display-buffer-at-bottom)
            (window-height . 0.3))))
  (add-to-list 'display-buffer-alist rule))

;; magit-status: full-frame (its own display function; restores layout on quit).
(with-eval-after-load 'magit
  (setq magit-display-buffer-function #'magit-display-buffer-fullframe-status-v1))

(provide 'init-ui-popups)
;;; init-ui-popups.el ends here
