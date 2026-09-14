# appearance -- theming and visual chrome.  All theme families installed;
# Catppuccin Mocha is the default (modus-themes is built into Emacs 30).
# See ../emacs/lisp/init-appearance.el and cavekit-foundation.md R4.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.ef-themes
    epkgs.doom-themes
    epkgs.catppuccin-theme
    epkgs.doom-modeline
    epkgs.rainbow-delimiters
  ];
}
