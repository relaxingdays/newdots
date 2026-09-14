;;; init-example-b.el --- Example feature module (stub, with a dependency) -*- lexical-binding: t; -*-

;;; Commentary:
;; Empty-but-ready template demonstrating a feature that depends on another
;; (`example-a').  The dependency is declared in `features/example-b.nix' via
;; `deps = [ "example-a" ]'; Nix validates it and loads `example-a' first.  See
;; ../README.md for the full convention.

;;; Code:

;; Nix guarantees `init-example-a' loads before this module.  The explicit
;; require is an optional runtime safeguard:
;;   (require 'init-example-a)

;; Feature configuration goes here.

(provide 'init-example-b)
;;; init-example-b.el ends here
