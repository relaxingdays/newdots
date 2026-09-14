#!/usr/bin/env bash
# Verify the Emacs config from the repo, to the extent possible WITHOUT the
# Nix-installed third-party packages present:
#   1. a fresh `emacs --batch` loading early-init.el + init.el raises no error
#      (no features load: the Nix-generated enabled-features.el is absent in the
#      repo, so this exercises the clean baseline);
#   2. the package-free CORE files byte-compile with zero warnings;
#   3. every feature module (lisp/init-<feature>.el) passes a package-free lint:
#      balanced parens, a lexical-binding cookie, and a matching `provide`.
#
# Full byte-compilation of the feature modules needs the third-party packages on
# `load-path`, which only exist after `home-manager switch`; run this script on
# the activated machine for the complete strict check.
set -euo pipefail

cd "$(dirname "$0")/.."        # -> shared-modules/emacs
ROOT="$PWD/emacs"

echo "== load test (fresh emacs --batch) =="
emacs -Q --batch \
  --eval "(setq user-emacs-directory \"$ROOT/\")" \
  -l "$ROOT/early-init.el" \
  -l "$ROOT/init.el" \
  --eval '(message "load OK")'

echo "== byte-compile core (warnings treated as errors) =="
emacs -Q --batch \
  --eval "(add-to-list 'load-path \"$ROOT/lisp\")" \
  --eval "(setq byte-compile-error-on-warn t)" \
  -f batch-byte-compile \
  "$ROOT"/early-init.el "$ROOT"/init.el \
  "$ROOT"/lisp/core-defaults.el "$ROOT"/lisp/init-loader.el
find "$ROOT" -name '*.elc' -delete

echo "== lint feature modules (package-free) =="
status=0
for f in "$ROOT"/lisp/init-*.el; do
  base="$(basename "$f" .el)"
  [ "$base" = "init-loader" ] && continue
  feat="${base}"                 # init-<feature>; provide symbol is `init-<feature>`
  # (a) balanced parens / readable
  if ! emacs -Q --batch --eval \
    "(with-temp-buffer (insert-file-contents \"$f\") (goto-char (point-min)) (check-parens))" \
    2>/dev/null; then
    echo "  FAIL $base: unbalanced parens"; status=1; continue
  fi
  # (b) lexical-binding cookie on the first line
  if ! head -1 "$f" | grep -q 'lexical-binding: t'; then
    echo "  FAIL $base: missing lexical-binding cookie"; status=1; continue
  fi
  # (c) provides its own feature symbol
  if ! grep -q "(provide '$feat)" "$f"; then
    echo "  FAIL $base: missing (provide '$feat)"; status=1; continue
  fi
  echo "  ok   $base"
done
[ "$status" -eq 0 ] || { echo "feature lint FAILED"; exit 1; }

echo "OK: clean core load, no core warnings, feature modules lint clean."
