;;; init-loader.el --- Load enabled feature modules -*- lexical-binding: t; -*-

;;; Commentary:
;; Reads the Nix-generated, dependency-ordered enabled-features list and loads
;; each `init-<feature>' module in that exact order.  Ordering is authoritative
;; from Nix -- this loader does NO sorting.  A feature absent from the list is
;; never loaded.  A listed module that cannot be found is reported clearly and
;; does NOT abort startup or block the remaining modules.

;;; Code:

(defvar my/enabled-features nil
  "Dependency-ordered list of enabled feature symbols.
Populated by the Nix-generated `enabled-features.el'.  Nothing outside that
generated file should set this.")

(defun my/load-enabled-features ()
  "Load the `init-<feature>' module for each feature in `my/enabled-features'.
Loads them in the exact order given by the Nix-generated list.  Missing modules
are reported via `display-warning' but never abort startup."
  ;; Populate `my/enabled-features' from the generated list file, if present.
  ;; Absent (e.g. running straight from the repo) => no features, clean load.
  (let ((list-file (expand-file-name "enabled-features.el" user-emacs-directory)))
    (when (file-exists-p list-file)
      (load list-file nil 'nomessage)))
  (dolist (feature my/enabled-features)
    (let ((module (intern (format "init-%s" feature))))
      (condition-case err
          (require module)
        (error
         (display-warning
          'my/loader
          (format "feature `%s': could not load module `%s': %s"
                  feature module (error-message-string err))
          :error))))))

(provide 'init-loader)
;;; init-loader.el ends here
