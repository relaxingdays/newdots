# completion -- the composable completion stack (vertico + friends + posframe).
# The ripgrep binary (for consult grep) is declared here so consult's project
# search works after activation.  See ../emacs/lisp/init-completion.el and
# cavekit-foundation.md R1.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.vertico
    epkgs.orderless
    epkgs.marginalia
    epkgs.consult
    epkgs.corfu
    epkgs.cape
    epkgs.embark
    epkgs.vertico-posframe
  ];
  binaries = pkgs: [ pkgs.ripgrep ];
}
