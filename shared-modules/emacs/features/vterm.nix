# vterm -- fast C-backed terminal emulator.  The native module is compiled by the
# Nix package (no runtime binary declared); runs the user's fish shell.
# See ../emacs/lisp/init-vterm.el and cavekit-tooling.md R1.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.vterm
  ];
}
