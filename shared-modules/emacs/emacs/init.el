;;; init.el --- Main orchestrator -*- lexical-binding: t; -*-

;;; Commentary:
;; The single entry point Emacs loads at startup.  Responsibilities, in order:
;;   1. Put `lisp/' on `load-path' (feature modules + core files live there).
;;   2. Load the always-on core defaults (`core-defaults').
;;   3. Load the isolated `custom-file' if it exists (Customize never touches
;;      this file).
;;   4. Load enabled feature modules in the dependency order computed by Nix.
;;
;; The module loader and the Nix-generated enabled-features list are wired in a
;; later build step; the insertion point is marked below so this file loads
;; cleanly on its own until then.

;;; Code:

;; lisp/ holds core files and feature modules.
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

;; Always-on, non-opinionated baseline (UTF-8, backups, custom-file path).
(require 'core-defaults)

;; use-package is built into Emacs 29+; feature modules use it freely.  Packages
;; are Nix-managed, so never let use-package invoke package.el.
(require 'use-package)
;; Nix owns packages; never let use-package call package.el.
;; (package-enable-at-startup is set in early-init.el, the only place it matters.)
(setq use-package-always-ensure nil)

;; Load Customize's isolated file if present (it must never write into init.el).
(when (and custom-file (file-exists-p custom-file))
  (load custom-file nil 'nomessage))

;; --- Enabled feature modules -------------------------------------------------
;; The module loader reads the Nix-generated, dependency-ordered enabled-features
;; list and `require's each `init-<feature>' in order.
(require 'init-loader)
(my/load-enabled-features)
;; -----------------------------------------------------------------------------

(provide 'init)
;;; init.el ends here
