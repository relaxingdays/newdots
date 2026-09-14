;;; early-init.el --- Pre-init startup tuning -*- lexical-binding: t; -*-

;;; Commentary:
;; Runs before the package system and the first GUI frame.  Nix (home-manager)
;; owns every Emacs package, so the built-in `package.el' must not initialise
;; here.  We raise the GC threshold for the duration of startup and restore it
;; afterward.  This file performs pre-frame UI-chrome tuning ONLY -- it never
;; loads feature modules (that is `init.el' via the module loader).

;;; Code:

;; Nix owns packages: keep the built-in package manager from initialising.
(setq package-enable-at-startup nil)

;; Raise the GC threshold during startup for speed; restore a sane steady-state
;; value once startup has finished (see the hook below).
(defvar my/early-init--gc-cons-threshold-orig gc-cons-threshold
  "Original `gc-cons-threshold' captured before startup, restored afterward.")

(setq gc-cons-threshold most-positive-fixnum)

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold
                  (max my/early-init--gc-cons-threshold-orig
                       (* 32 1024 1024)))))    ; ~32 MiB steady state

;; Pre-frame UI chrome only.  No module loading in early-init.
(menu-bar-mode -1)
(when (fboundp 'tool-bar-mode) (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))
(setq inhibit-startup-screen t)
(setq frame-inhibit-implied-resize t)

;; Reduce flash-of-unstyled-frame: paint the initial frame in the default
;; theme's (Catppuccin Mocha) base colors *before* it is displayed.  The full
;; theme is applied later by the `appearance' feature during init.  These match
;; catppuccin-mocha `base'/`text'; if the appearance feature is disabled or a
;; different theme is chosen, this only affects the very first frame's backdrop.
(push '(background-color . "#1e1e2e") default-frame-alist)
(push '(foreground-color . "#cdd6f4") default-frame-alist)

(provide 'early-init)
;;; early-init.el ends here
