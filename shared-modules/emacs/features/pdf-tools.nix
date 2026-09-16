# pdf-tools -- view compiled PDFs (Typst/Org output) in Emacs.  epdfinfo ships with
# the Nix package, so no binary is declared.  See ../emacs/lisp/init-pdf-tools.el
# and cavekit-writing.md R1.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.pdf-tools
  ];
}
