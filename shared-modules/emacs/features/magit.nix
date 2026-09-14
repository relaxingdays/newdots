# magit -- Git porcelain.  Declares the git binary; soft-uses evil's leader
# definer for SPC g.  See ../emacs/lisp/init-magit.el and cavekit-programming.md R3.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.magit
  ];
  binaries = pkgs: [ pkgs.git ];
}
