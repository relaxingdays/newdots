;;; init-pdf-tools.el --- PDF viewing -*- lexical-binding: t; -*-

;;; Commentary:
;; pdf-tools as the viewer for `.pdf' files (compiled Typst/Org output and any PDF).
;; Opening a PDF activates `pdf-view-mode' (deferred load via `:mode`), with the
;; `epdfinfo' server provided by the Nix package.  No leader key: viewing is
;; automatic.

;;; Code:

(require 'use-package)

(use-package pdf-tools
  :ensure nil
  :mode ("\\.pdf\\'" . pdf-view-mode)
  :magic ("%PDF" . pdf-view-mode)
  :config
  (pdf-tools-install :no-query)
  (setq-default pdf-view-display-size 'fit-page))

(provide 'init-pdf-tools)
;;; init-pdf-tools.el ends here
