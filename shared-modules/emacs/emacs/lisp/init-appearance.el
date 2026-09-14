;;; init-appearance.el --- Theming and visual chrome -*- lexical-binding: t; -*-

;;; Commentary:
;; All four theme families are installed (ef-themes, doom-themes, catppuccin,
;; and the built-in modus-themes), but only Catppuccin Mocha is applied by
;; default -- loaded here as early as the feature loader allows, to minimize a
;; flash of the default theme.  The other families stay available via
;; `M-x load-theme'.  Plus doom-modeline, relative line numbers, current-line
;; highlight, and delimiter coloring.

;;; Code:

(require 'use-package)

;; ef-themes, doom-themes, and the built-in modus-themes are installed and their
;; variants are discoverable by `load-theme' (they live on the theme load path);
;; they are intentionally NOT enabled here.

;; Default theme: Catppuccin Mocha.  Set the flavor before loading the theme.
(use-package catppuccin-theme
  :ensure nil
  :init (setq catppuccin-flavor 'mocha)
  :config (load-theme 'catppuccin :no-confirm))

(use-package doom-modeline
  :ensure nil
  :config (doom-modeline-mode 1))

;; Relative line numbers (nvim number + relativenumber).
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

;; Highlight the current line.
(global-hl-line-mode 1)

;; Color nested delimiters in code buffers.
(use-package rainbow-delimiters
  :ensure nil
  :hook (prog-mode . rainbow-delimiters-mode))

(provide 'init-appearance)
;;; init-appearance.el ends here
