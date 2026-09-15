;;; init-keybinds.el --- Central keybinding scheme -*- lexical-binding: t; -*-

;;; Commentary:
;; The coherent keybinding scheme that ties the config together:
;;   - the SPC leader taxonomy (top-level leaves + which-key group labels),
;;   - the built-in-command leader groups (+file-ops / +buffer / +project /
;;     +help / +toggle / +quit),
;;   - the `C-SPC' window-management prefix mirroring the user's tmux prefix, and
;;   - `C-hjkl' directional window navigation (windmove), with help moved to <f1>.
;;
;; The leader/localleader INFRASTRUCTURE (my/leader-set, my/localleader-set) lives
;; in init-evil; this feature only uses it.  Feature-specific leaves (git, code,
;; org, notes, typst/elisp localleader) are registered by their own modules.
;; GUI-only: plain `windmove', no tmux-navigator.

;;; Code:

;; --- Small helper commands ---------------------------------------------------

(defun my/delete-current-file ()
  "Delete the file the current buffer is visiting, then kill the buffer."
  (interactive)
  (let ((file (buffer-file-name)))
    (if (and file (y-or-n-p (format "Delete %s? " file)))
        (progn (delete-file file) (kill-buffer))
      (message "Buffer is not visiting a file"))))

(defun my/copy-file-path ()
  "Copy the current buffer's file path to the kill ring."
  (interactive)
  (let ((path (buffer-file-name)))
    (if path (progn (kill-new path) (message "%s" path))
      (message "Buffer is not visiting a file"))))

(defun my/toggle-theme ()
  "Choose a theme: `consult-theme' when available, else `load-theme'."
  (interactive)
  (call-interactively (if (fboundp 'consult-theme) #'consult-theme #'load-theme)))

;; --- C-SPC window-management prefix (mirrors the tmux C-Space prefix) ---------
;; h/j/k/l split with focus following the new window, matching tmux prefix+hjkl.

(defun my/window-split-left ()
  "Split side-by-side; keep focus in the left window."
  (interactive) (split-window-right))

(defun my/window-split-right ()
  "Split side-by-side; move focus to the new right window."
  (interactive) (select-window (split-window-right)))

(defun my/window-split-up ()
  "Split stacked; keep focus in the top window."
  (interactive) (split-window-below))

(defun my/window-split-down ()
  "Split stacked; move focus to the new bottom window."
  (interactive) (select-window (split-window-below)))

(defvar my/window--zoom-config nil
  "Saved window configuration for `my/window-zoom-toggle'.")

(defun my/window-zoom-toggle ()
  "Toggle maximizing the current window (tmux prefix z)."
  (interactive)
  (if my/window--zoom-config
      (progn (set-window-configuration my/window--zoom-config)
             (setq my/window--zoom-config nil))
    (setq my/window--zoom-config (current-window-configuration))
    (delete-other-windows)))

(defvar my/window-map
  (let ((map (make-sparse-keymap)))
    (define-key map (kbd "h") #'my/window-split-left)
    (define-key map (kbd "j") #'my/window-split-down)
    (define-key map (kbd "k") #'my/window-split-up)
    (define-key map (kbd "l") #'my/window-split-right)
    (define-key map (kbd "d") #'delete-window)
    (define-key map (kbd "x") #'delete-window)   ; tmux prefix x = kill pane
    (define-key map (kbd "z") #'my/window-zoom-toggle)
    (define-key map (kbd "=") #'balance-windows)
    (define-key map (kbd "o") #'other-window)
    map)
  "Keymap for the `C-SPC' window-management prefix.")

;; Global prefix (works in any Evil state; C-SPC was `set-mark-command').
(global-set-key (kbd "C-SPC") my/window-map)

;; C-hjkl directional window navigation (mirrors tmux C-hjkl pane nav).
(global-set-key (kbd "C-h") #'windmove-left)
(global-set-key (kbd "C-j") #'windmove-down)
(global-set-key (kbd "C-k") #'windmove-up)
(global-set-key (kbd "C-l") #'windmove-right)

;; C-h is now window-left; move the help prefix to <f1>.  Help is NOT lost:
;; <f1> and the `SPC h' group both reach the help commands.
(global-set-key (kbd "<f1>") 'help-command)

;; --- SPC leader: top-level leaves + built-in groups --------------------------

(with-eval-after-load 'init-evil
  ;; Top level.
  (my/leader-set "SPC" #'execute-extended-command "M-x")
  (my/leader-set "w"   #'save-buffer "save")
  ;; +file/find file-ops (complements the completion feature's Telescope cluster).
  (my/leader-set "fR" #'rename-visited-file "rename")
  (my/leader-set "fD" #'my/delete-current-file "delete")
  (my/leader-set "fS" #'write-file "save-as")
  (my/leader-set "fy" #'my/copy-file-path "copy-path")
  ;; +buffer (built-ins).
  (my/leader-set "bd" #'kill-current-buffer "kill")
  (my/leader-set "br" #'revert-buffer "revert")
  (my/leader-set "bn" #'next-buffer "next")
  (my/leader-set "bp" #'previous-buffer "prev")
  (my/leader-set "bi" #'ibuffer "ibuffer")
  (my/leader-set "bs" #'scratch-buffer "scratch")
  ;; +project (project.el).
  (my/leader-set "pp" #'project-switch-project "switch")
  (my/leader-set "pf" #'project-find-file "find-file")
  (my/leader-set "pb" #'project-switch-to-buffer "buffer")
  (my/leader-set "pd" #'project-dired "dired")
  (my/leader-set "pc" #'project-compile "compile")
  ;; +help.
  (my/leader-set "hf" #'describe-function "fn")
  (my/leader-set "hv" #'describe-variable "var")
  (my/leader-set "hk" #'describe-key "key")
  (my/leader-set "hm" #'describe-mode "mode")
  (my/leader-set "ho" #'describe-symbol "symbol")
  (my/leader-set "hi" #'info "info")
  ;; +toggle.
  (my/leader-set "tl" #'display-line-numbers-mode "line-numbers")
  (my/leader-set "tw" #'whitespace-mode "whitespace")
  (my/leader-set "tt" #'toggle-truncate-lines "truncate")
  (my/leader-set "tT" #'my/toggle-theme "theme")
  ;; +quit.
  (my/leader-set "qq" #'save-buffers-kill-terminal "quit")
  (my/leader-set "qQ" #'kill-emacs "kill")
  (my/leader-set "qf" #'delete-frame "del-frame")
  (my/leader-set "qr" #'restart-emacs "restart"))

;; which-key group labels (owned here so every prefix shows a consistent +label
;; even when only some of its leaves are enabled).
(with-eval-after-load 'which-key
  (which-key-add-key-based-replacements
    "SPC f" "+file/find"
    "SPC b" "+buffer"
    "SPC p" "+project"
    "SPC g" "+git"
    "SPC c" "+code"
    "SPC o" "+org"
    "SPC n" "+notes"
    "SPC h" "+help"
    "SPC t" "+toggle"
    "SPC q" "+quit"))

(provide 'init-keybinds)
;;; init-keybinds.el ends here
