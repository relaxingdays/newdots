# Example feature (stub) — see ../emacs/README.md and ../features/default.nix.
#
# Schema for every features/<name>.nix:
#   enable   : bool                 -- whether this feature is active
#   deps     : [ "<feature-name>" ] -- feature names this one requires (default [])
#   packages : epkgs: [ ... ]       -- Emacs packages Nix installs when enabled
#
# <name> (the filename) is the feature identity: it must match the Elisp module
# lisp/init-<name>.el and is the string used in other features' `deps`.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [ ]; # e.g. [ epkgs.vertico epkgs.corfu ]
}
