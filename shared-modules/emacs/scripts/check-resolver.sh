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
  # Mock pkgs covering every attribute any enabled feature's `binaries` reads.
  pkgs = {
    ripgrep = "ripgrep"; git = "git"; direnv = "direnv"; nixd = "nixd";
    tinymist = "tinymist"; typst = "typst"; enchant = "enchant";
    jetbrains-mono = "jetbrains-mono";
    hunspellDicts = { en_US = "en_US"; };
    nerd-fonts = { symbols-only = "nerd-symbols"; };
  };
  bins = r.binaries pkgs;
  idx = n: lib.lists.findFirstIndex (x: x == n) (-1) r.enabledNames;
  ordered = deps: name: lib.all (d: (idx d) < (idx name)) deps;

  # Synthetic fixture exercising the disabled-exclusion path (the real registry
  # has every feature enabled, so it cannot test exclusion on its own).
  synFeatures = {
    on  = { enable = true;  packages = e: [ ]; binaries = p: [ p.git ]; };
    off = { enable = false; packages = e: [ ]; binaries = p: [ p.nixd ]; };
  };
  synBins = (import ${DIR}/features/resolve.nix { inherit lib; features = synFeatures; }).binaries pkgs;
in
  assert ordered [ "eglot" "treesit" ] "lang-nix";
  assert ordered [ "eglot" "treesit" ] "lang-typst";
  assert ordered [ "org" ] "org-roam";
  assert ordered [ "org" ] "org-typst";
  assert ordered [ "completion" "dired" ] "nerd-icons";
  assert ordered [ "completion" ] "completion-extras";
  assert (lib.count (x: x == "typst") bins) == 1;   # dedup: shared typst -> one entry
  assert (builtins.elem "enchant" bins);             # jinx binary present
  assert (builtins.elem "nerd-symbols" bins);        # nerd font present
  assert (builtins.elem "jetbrains-mono" bins);      # typography font present
  assert (builtins.elem "git" synBins);              # enabled feature contributes
  assert !(builtins.elem "nixd" synBins);            # disabled feature excluded
  "resolver checks passed"
EOF

echo "== resolver checks (nix-instantiate --eval) =="
result="$(nix-instantiate --eval --strict --expr "$EXPR")"
echo "$result"
echo "OK: $result"
