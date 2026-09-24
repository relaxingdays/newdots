;;; init-browsing.el --- In-Emacs web browsing (eww-only) -*- lexical-binding: t; -*-

;;; Commentary:
;; eww is the browser: `browse-url' routes to it, search uses Kagi, and `SPC "'
;; turns the current window into eww (vterm-style same-window).  `link-hint' gives
;; keyboard link-following, and a capture key stores the page (or the selected
;; region) into the Org web templates without leaving browsing.
;;
;; Deliberately eww-only -- no xwidget/WebKit, no adblock (eww runs no JS and is
;; ad-light by nature).  JS web-apps (Google Docs/Classroom) stay in an external
;; browser.  See cavekit-browsing.md.

;;; Code:

(require 'use-package)

(use-package eww
  :ensure nil
  :defer t
  :init
  ;; Route all URLs/links through eww; a non-URL query searches Kagi.
  (setq browse-url-browser-function #'eww-browse-url
        eww-search-prefix "https://kagi.com/search?q=")
  :config
  ;; Sane reading defaults.
  (setq eww-auto-rename-buffer 'title     ; name the buffer after the page title
        shr-max-image-proportion 0.7      ; keep images from dominating the page
        shr-use-colors t
        shr-width nil)                     ; wrap prose to the window width
  ;; ol-eww registers the Org store-link handler for eww pages (URL + title),
  ;; used by capture-from-page below (also required in init-org.el).
  (require 'ol-eww nil t))

(use-package link-hint
  :ensure nil
  :defer t
  :commands (link-hint-open-link))

(defun my/eww-here ()
  "Open `eww' in the CURRENT window (vterm-style same-window)."
  (interactive)
  (let ((display-buffer-overriding-action '((display-buffer-same-window))))
    (call-interactively #'eww)))

(defun my/eww-capture ()
  "Store the current eww page link and capture it into an Org web template.
With an active region, capture the selection as a quote (\"web quote\"); otherwise
capture the page as a link entry (\"web link\").  The stored link (URL + title)
comes from `ol-eww'.  Capture returns to eww on finalize via the ui-popups
capture pane (cavekit-ui-presentation.md R2)."
  (interactive)
  ;; Explicit ol-eww store (org-capture also auto-stores `%a' from this buffer;
  ;; kept as belt-and-suspenders so the URL + title link is always present).
  (org-store-link nil)
  (org-capture nil (if (use-region-p) "wq" "wl")))

;; `SPC "' turns the current window into eww.  Self-registered via the
;; compile-safe `my/leader-set' FUNCTION (F-001); no-op when evil is disabled.
(with-eval-after-load 'init-evil
  (my/leader-set "\"" #'my/eww-here "browse (eww)"))

;; In-buffer eww keys: `f' follows a link via link-hint, `c' captures the
;; page/selection.  Registered with `general-define-key' (the sanctioned macro
;; `my/leader-set' itself wraps -- autoloads at compile, so it is F-001-safe),
;; guarded on both init-evil (general loaded) and eww (eww-mode-map exists).
(with-eval-after-load 'init-evil
  (with-eval-after-load 'eww
    (general-define-key
     :states '(normal visual motion)
     :keymaps 'eww-mode-map
     "f" '(link-hint-open-link :which-key "follow link")
     "c" '(my/eww-capture :which-key "capture to org"))))

(provide 'init-browsing)
;;; init-browsing.el ends here
