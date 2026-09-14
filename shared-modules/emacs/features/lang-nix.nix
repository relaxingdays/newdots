# lang-nix -- Nix language support: nix-ts-mode + nixd LSP (via eglot).  nixd is
# declared as a global fallback; a project devshell may override it on exec-path.
# See ../emacs/lisp/init-lang-nix.el and cavekit-programming.md R5.
{
  enable = true;
  deps = [ "eglot" "treesit" ];
  packages = epkgs: [
    epkgs.nix-ts-mode
  ];
  binaries = pkgs: [ pkgs.nixd ];
}
