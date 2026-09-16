# helpful -- richer *Help* buffers.  Upgrades the +help group transparently via
# command remapping (no leader rebinding).  See ../emacs/lisp/init-helpful.el and
# cavekit-polish.md R2.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.helpful
  ];
}
