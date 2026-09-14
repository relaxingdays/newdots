# Pure resolver for the feature registry.
#
# Given the merged registry (from features/default.nix), it:
#   1. computes the enabled set (enable == true), and
#   2. strictly validates the dependency closure: an enabled feature whose dep
#      is absent from the registry or disabled fails the build with a clear,
#      named error (no silent auto-enable).
#
# Kept separate from the home-manager module (default.nix) so the logic is
# unit-testable without a full home-manager evaluation.
{ lib, features }:
let
  inherit (lib) filterAttrs attrNames;

  # (1) Enabled set.
  enabled = filterAttrs (_: f: f.enable or false) features;
  enabledNames = attrNames enabled;

  # (2) Strict dependency-closure validation. Throws on the first offending dep.
  checkFeature = name:
    let deps = features.${name}.deps or [ ];
    in map
      (dep:
        if !(features ? ${dep}) then
          throw "emacs feature '${name}' depends on '${dep}', which is not registered in features/default.nix"
        else if !(features.${dep}.enable or false) then
          throw "emacs feature '${name}' depends on '${dep}', which is disabled (set enable = true in features/${dep}.nix)"
        else dep)
      deps;

  # Force every validation so the throws fire during evaluation.
  validated = lib.all (name: builtins.deepSeq (checkFeature name) true) enabledNames;
in
lib.seq validated {
  # Names of enabled features (unordered here; ordering added in a later step).
  inherit enabledNames;
}
