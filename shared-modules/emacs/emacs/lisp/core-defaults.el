;;; core-defaults.el --- Baseline defaults & state isolation -*- lexical-binding: t; -*-

;;; Commentary:
;; Neutral, non-opinionated baseline loaded unconditionally by `init.el'.  It
;; isolates Customize's file, relocates backups / auto-saves / lockfiles out of
;; the (version-controlled) config tree, and defaults to UTF-8.  No feature or
;; editor-behavior choices belong here -- those are feature modules.

;;; Code:

(defconst my/state-directory
  (expand-file-name
   "emacs/"
   (or (getenv "XDG_STATE_HOME")
       (expand-file-name ".local/state" (getenv "HOME"))))
  "Directory for Emacs transient state (custom-file, backups, auto-saves, locks).
Kept outside the config tree so normal Emacs use never dirties tracked files.")

(defun my/state-dir (subdir)
  "Return SUBDIR under `my/state-directory', creating it if needed."
  (let ((dir (expand-file-name subdir my/state-directory)))
    (unless (file-directory-p dir) (make-directory dir t))
    dir))

;; Isolate Customize so it never writes into init.el.
(setq custom-file (expand-file-name "custom.el" (my/state-dir ".")))

;; Backups.
(setq backup-directory-alist `((".*" . ,(my/state-dir "backups"))))

;; Auto-saves.
(setq auto-save-file-name-transforms `((".*" ,(my/state-dir "auto-saves") t)))

;; Lockfiles (Emacs 28+).
(setq lock-file-name-transforms `((".*" ,(my/state-dir "lockfiles") t)))

;; UTF-8 everywhere.
(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)
(set-language-environment "UTF-8")

(provide 'core-defaults)
;;; core-defaults.el ends here
