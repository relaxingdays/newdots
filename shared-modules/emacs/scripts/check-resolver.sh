#!/usr/bin/env bash
# Pure-eval checks for the feature resolver (features/resolve.nix) against the
# real registry -- no home-manager evaluation needed.  Asserts:
#   * dependency toposort ordering (a dep precedes its dependents);
#   * non-Emacs binary dedup (a binary declared by two enabled features appears
#     once -- e.g. `typst` from lang-typst + org-typst);
#   * only enabled features contribute binaries.
set -euo pipefail

DIR="$(cd "$(dirname "$0")/.." && pwd)"   # -> shared-modules/emacs

read -r -d '' EXPR <<EOF || true
let
  lib = (import <nixpkgs> {}).lib;
  features = import ${DIR}/features;
  r = import ${DIR}/features/resolve.nix { inherit lib features; };
  pkgs = { ripgrep="ripgrep"; git="git"; direnv="direnv"; nixd="nixd"; tinymist="tinymist"; typst="typst"; };
  bins = r.binaries pkgs;
  idx = n: lib.lists.findFirstIndex (x: x == n) (-1) r.enabledNames;
  ordered = deps: name: lib.all (d: (idx d) < (idx name)) deps;
in
  assert ordered [ "eglot" "treesit" ] "lang-nix";
  assert ordered [ "eglot" "treesit" ] "lang-typst";
  assert ordered [ "org" ] "org-roam";
  assert ordered [ "org" ] "org-typst";
  assert (lib.count (x: x == "typst") bins) == 1;   # dedup: shared typst -> one entry
  assert !(builtins.elem "px-disabled" bins);        # only enabled contribute
  "resolver checks passed"
EOF

echo "== resolver checks (nix-instantiate --eval) =="
result="$(nix-instantiate --eval --strict --expr "$EXPR")"
echo "$result"
echo "OK: $result"
