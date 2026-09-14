;;; init-example-a.el --- Example feature module (stub) -*- lexical-binding: t; -*-

;;; Commentary:
;; Empty-but-ready template following the module authoring convention (see
;; ../README.md).  A feature module is a single file `init-<feature>.el' whose
;; <feature> matches the Nix registry entry `features/<feature>.nix' and is the
;; symbol passed to `provide'.  Copy this file, add configuration, register the
;; feature in Nix, and enable it.

;;; Code:

;; Optional runtime safeguard.  Load order is already guaranteed by Nix's
;; toposort, so this is belt-and-suspenders and usually unnecessary:
;;   (require 'init-<dep>)

;; Feature configuration goes here.

(provide 'init-example-a)
;;; init-example-a.el ends here
