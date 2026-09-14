# lang-typst -- Typst support: typst-ts-mode + tinymist LSP (via eglot) + live
# preview.  Declares the tinymist (LSP) and typst (compiler) binaries.  The typst
# compiler is shared with notetaking/org-typst and deduplicated by the resolver.
# See ../emacs/lisp/init-lang-typst.el and cavekit-programming.md R7.
{
  enable = true;
  deps = [ "eglot" "treesit" ];
  packages = epkgs: [
    epkgs.typst-ts-mode
    epkgs.typst-preview
  ];
  binaries = pkgs: [ pkgs.tinymist pkgs.typst ];
}
