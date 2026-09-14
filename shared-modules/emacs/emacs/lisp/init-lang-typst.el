;;; init-lang-typst.el --- Typst language support -*- lexical-binding: t; -*-

;;; Commentary:
;; typst-ts-mode for `.typ' files (tree-sitter) with the tinymist LSP via Eglot,
;; plus live preview.  `SPC p' toggles the preview (mirrors the user's Neovim
;; bind) and is registered via `init-evil' only when the leader-definer is
;; present.  The tinymist and typst binaries are declared in
;; features/lang-typst.nix.  Depends on eglot + treesit.

;;; Code:

(require 'use-package)

(use-package typst-ts-mode
  :ensure nil
  :mode "\\.typ\\'"
  :hook (typst-ts-mode . eglot-ensure)
  :config
  (with-eval-after-load 'eglot
    (add-to-list 'eglot-server-programs '(typst-ts-mode . ("tinymist")))))

(use-package typst-preview
  :ensure nil
  :defer t)

;; `typst-preview-mode' is autoloaded, so this bind does not force a load.
(with-eval-after-load 'init-evil
  (my/leader-def
    "p" '(typst-preview-mode :which-key "typst preview")))

(provide 'init-lang-typst)
;;; init-lang-typst.el ends here
