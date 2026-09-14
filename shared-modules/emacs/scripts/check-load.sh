#!/usr/bin/env bash
# Verify the Emacs config loads cleanly from the repo:
#   1. a fresh `emacs --batch` loading early-init.el + init.el raises no error;
#   2. every config file byte-compiles with no warnings (warnings are failures).
# Runs without the Nix-generated enabled-features.el present (repo state), which
# means no features load -- exactly the clean baseline we want to guarantee.
set -euo pipefail

cd "$(dirname "$0")/.."        # -> shared-modules/emacs
ROOT="$PWD/emacs"

echo "== load test (fresh emacs --batch) =="
emacs -Q --batch \
  --eval "(setq user-emacs-directory \"$ROOT/\")" \
  -l "$ROOT/early-init.el" \
  -l "$ROOT/init.el" \
  --eval '(message "load OK")'

echo "== byte-compile (warnings treated as errors) =="
emacs -Q --batch \
  --eval "(add-to-list 'load-path \"$ROOT/lisp\")" \
  --eval "(setq byte-compile-error-on-warn t)" \
  -f batch-byte-compile "$ROOT"/early-init.el "$ROOT"/init.el "$ROOT"/lisp/*.el
find "$ROOT" -name '*.elc' -delete

echo "OK: clean load, no warnings."
