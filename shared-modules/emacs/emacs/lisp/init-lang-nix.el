;;; init-lang-nix.el --- Nix language support -*- lexical-binding: t; -*-

;;; Commentary:
;; nix-ts-mode for `.nix' files (tree-sitter) with the nixd LSP via Eglot.
;; Eglot auto-starts in nix-ts-mode buffers; the nixd binary is declared in
;; features/lang-nix.nix as a global fallback, and a project devshell (see
;; init-devshell) may override it on exec-path.  Depends on eglot + treesit.

;;; Code:

(require 'use-package)

(use-package nix-ts-mode
  :ensure nil
  :mode "\\.nix\\'"
  :hook (nix-ts-mode . eglot-ensure)
  :config
  (with-eval-after-load 'eglot
    (add-to-list 'eglot-server-programs '(nix-ts-mode . ("nixd")))))

(provide 'init-lang-nix)
;;; init-lang-nix.el ends here
