# org-typst -- ox-typst export backend (Org -> PDF via Typst, not LaTeX).
# Declares the typst compiler binary; shared with programming/lang-typst and
# deduplicated by the resolver.  See ../emacs/lisp/init-org-typst.el and
# cavekit-notetaking.md R3.
{
  enable = true;
  deps = [ "org" ];
  packages = epkgs: [
    epkgs.ox-typst
  ];
  binaries = pkgs: [ pkgs.typst ];
}
