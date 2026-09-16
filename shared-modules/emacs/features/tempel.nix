# tempel -- lightweight template/snippet expansion, surfaced through the corfu/cape
# capf.  tempel-collection provides a starter template set.  See
# ../emacs/lisp/init-tempel.el and cavekit-writing.md R4.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.tempel
    epkgs.tempel-collection
  ];
}
