# typography -- base fonts (JetBrains Mono @14pt, line-spacing, no ligatures) +
# a proportional variable-pitch face for prose.  No Emacs package; declares the
# JetBrains Mono font.  See ../emacs/lisp/init-typography.el and cavekit-visuals.md R1.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [ ];
  binaries = pkgs: [
    pkgs.jetbrains-mono
  ];
}
