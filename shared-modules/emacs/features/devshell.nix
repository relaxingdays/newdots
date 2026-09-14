# devshell -- envrc + direnv integration so per-project Nix devshell tools are
# applied buffer-locally (eglot/compile/shells).  Declares the direnv binary.
# See ../emacs/lisp/init-devshell.el and cavekit-programming.md R4.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.envrc
  ];
  binaries = pkgs: [ pkgs.direnv ];
}
