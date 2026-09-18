# browsing -- in-Emacs web browsing on the built-in eww text browser (eww-only;
# no xwidget/WebKit).  link-hint gives keyboard link-following; browse-url routes
# to eww, search uses Kagi, and a capture key stores pages/selections into Org.
# eww/ol-eww/browse-url are built-in, so only link-hint is installed.
# See ../emacs/lisp/init-browsing.el and cavekit-browsing.md.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.link-hint
  ];
}
