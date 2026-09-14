# org-roam -- networked notes (SQLite backlinks + graph).  Emacs 30 has built-in
# SQLite and org-roam's bundled emacsql uses it, so no standalone sqlite binary
# is declared.  See ../emacs/lisp/init-org-roam.el and cavekit-notetaking.md R2.
{
  enable = true;
  deps = [ "org" ];
  packages = epkgs: [
    epkgs.org-roam
  ];
}
