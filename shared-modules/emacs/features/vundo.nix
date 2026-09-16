# vundo -- visual undo-tree over Emacs's built-in undo (no undo-tree package).
# See ../emacs/lisp/init-vundo.el and cavekit-polish.md R3.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.vundo
  ];
}
