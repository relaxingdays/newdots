# treesit -- tree-sitter setup.  Grammars are provided declaratively by Nix
# (all-grammars bundle) instead of compiled at runtime; the built-in treesit
# handles the rest.  See ../emacs/lisp/init-treesit.el and cavekit-programming.md R2.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.treesit-grammars.with-all-grammars
  ];
}
