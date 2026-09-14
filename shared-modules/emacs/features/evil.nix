# evil -- Vim modal editing + shared leader-key infrastructure.
# See ../emacs/lisp/init-evil.el and cavekit-foundation.md R3.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.evil
    epkgs.evil-collection
    epkgs.evil-surround
    epkgs.evil-commentary
    epkgs.general
  ];
}
