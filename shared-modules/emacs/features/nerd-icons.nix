# nerd-icons -- icon glyphs across marginalia, corfu, and dirvish.  Requires a Nerd
# Font (declared here; provisioned via home.packages font-linking, not PATH).
# deps completion+dired so its integrations wire into already-loaded modules.
# See ../emacs/lisp/init-nerd-icons.el and cavekit-polish.md R1.
{
  enable = true;
  deps = [ "completion" "dired" ];
  packages = epkgs: [
    epkgs.nerd-icons
    epkgs.nerd-icons-completion
    epkgs.nerd-icons-corfu
  ];
  binaries = pkgs: [
    pkgs.nerd-fonts.symbols-only
  ];
}
