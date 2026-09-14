;;; init-devshell.el --- Nix devshell integration (envrc/direnv) -*- lexical-binding: t; -*-

;;; Commentary:
;; envrc applies a project's direnv environment (e.g. `.envrc' with `use flake')
;; buffer-locally, so Eglot, compilation, and shells launched from a project's
;; buffers pick up that project's Nix devshell tools instead of only the global
;; ones -- correctly isolated per project.  Requires the direnv binary (declared
;; in features/devshell.nix).

;;; Code:

(require 'use-package)

(use-package envrc
  :ensure nil
  ;; Enable late so envrc's buffer-local hook runs after other minor modes.
  :hook (after-init . envrc-global-mode))

(provide 'init-devshell)
;;; init-devshell.el ends here
