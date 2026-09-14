# Feature registry — assembled from an EXPLICIT, manual imports list.
#
# Each feature is registered by name below. There is NO directory auto-scan: a
# feature whose file exists in this directory but is NOT listed here is simply
# not part of the registry (and thus never enabled or loaded).
#
# To add a feature (two edits total):
#   1. Create features/<name>.nix          ({ enable; deps ? []; packages; })
#   2. Add `<name> = import ./<name>.nix;`  to the list below
#
# The attribute name MUST match the filename and the Elisp module
# lisp/init-<name>.el.
{
  example-a = import ./example-a.nix;
  example-b = import ./example-b.nix;
}
