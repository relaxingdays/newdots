;;; init-treesit.el --- Tree-sitter setup -*- lexical-binding: t; -*-

;;; Commentary:
;; Tree-sitter configuration.  Grammars are provided by Nix
;; (treesit-grammars.with-all-grammars) rather than compiled at runtime.  This
;; module raises the font-lock detail level and remaps common built-in modes to
;; their `*-ts-mode' equivalents when the grammar is available.  Per-language
;; modes that ship their own tree-sitter major mode (lang-nix -> nix-ts-mode,
;; lang-typst -> typst-ts-mode) register themselves in their own features.

;;; Code:

;; treesit is built-in but not preloaded; `treesit-ready-p' below needs it.
(require 'treesit)

;; Richest tree-sitter font-lock.
(setq treesit-font-lock-level 4)

;; Remap legacy modes to tree-sitter modes, but only when the grammar is really
;; available so a missing grammar never breaks opening a file.  The grammar name
;; is stated explicitly per row -- it does not always match the mode name (e.g.
;; `js-ts-mode' uses the `javascript' grammar, not `js').
(dolist (spec '((sh-mode      bash-ts-mode   bash)
                (js-mode      js-ts-mode     javascript)
                (js-json-mode json-ts-mode   json)
                (python-mode  python-ts-mode python)
                (css-mode     css-ts-mode    css)
                (yaml-mode    yaml-ts-mode   yaml)))
  (pcase-let ((`(,legacy ,ts ,lang) spec))
    (when (treesit-ready-p lang t)
      (add-to-list 'major-mode-remap-alist (cons legacy ts)))))

(provide 'init-treesit)
;;; init-treesit.el ends here
