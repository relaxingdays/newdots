;;; init-lang-typst.el --- Typst language support -*- lexical-binding: t; -*-

;;; Commentary:
;; typst-ts-mode for `.typ' files (tree-sitter) with the tinymist LSP via Eglot,
;; plus live preview.  Mode-specific keys live on the `,' localleader in
;; typst buffers: `,p' toggles preview, `,c' compiles.  The tinymist and typst
;; binaries are declared in features/lang-typst.nix.  Depends on eglot + treesit.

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

;; Typst localleader (`,' in typst-ts-mode).  Wrapped so `typst-ts-mode-map'
;; exists; no global `SPC p' any more (that key is now the +project group).
(with-eval-after-load 'init-evil
  (with-eval-after-load 'typst-ts-mode
    (my/localleader-set 'typst-ts-mode-map "p" #'typst-preview-mode "preview")
    (my/localleader-set 'typst-ts-mode-map "c" #'typst-ts-compile "compile")))

(provide 'init-lang-typst)
;;; init-lang-typst.el ends here
