# dired -- dirvish file-manager frontend (Oil-like).  Soft-uses evil's leader
# definer for SPC d (no hard dep).  See ../emacs/lisp/init-dired.el and
# cavekit-foundation.md R5.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.dirvish
  ];
}
