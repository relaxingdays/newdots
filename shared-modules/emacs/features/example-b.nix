# Example feature (stub) demonstrating a dependency on another feature.
#
# `deps = [ "example-a" ]` means Nix requires example-a to be enabled (strict
# validation errors otherwise) and loads lisp/init-example-a.el before this one.
# Disabled by default so the default build stays minimal.
{
  enable = false;
  deps = [ "example-a" ];
  packages = epkgs: [ ];
}
