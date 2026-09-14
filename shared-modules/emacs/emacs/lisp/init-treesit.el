;;; init-treesit.el --- Tree-sitter setup -*- lexical-binding: t; -*-

;;; Commentary:
;; Tree-sitter configuration.  Grammars are provided by Nix
;; (treesit-grammars.with-all-grammars) rather than compiled at runtime.  This
;; module raises the font-lock detail level and remaps common built-in modes to
;; their `*-ts-mode' equivalents when the grammar is available.  Per-language
;; modes that ship their own tree-sitter major mode (lang-nix -> nix-ts-mode,
;; lang-typst -> typst-ts-mode) register themselves in their own features.

;;; Code:

;; Richest tree-sitter font-lock.
(setq treesit-font-lock-level 4)

;; Remap legacy modes to tree-sitter modes, but only when the grammar is really
;; available so a missing grammar never breaks opening a file.
(dolist (mapping '((sh-mode      . bash-ts-mode)
                   (js-mode      . js-ts-mode)
                   (js-json-mode . json-ts-mode)
                   (python-mode  . python-ts-mode)
                   (css-mode     . css-ts-mode)
                   (yaml-mode    . yaml-ts-mode)))
  (let* ((lang (intern (string-remove-suffix "-ts-mode"
                                             (symbol-name (cdr mapping))))))
    (when (treesit-ready-p lang t)
      (add-to-list 'major-mode-remap-alist mapping))))

(provide 'init-treesit)
;;; init-treesit.el ends here
