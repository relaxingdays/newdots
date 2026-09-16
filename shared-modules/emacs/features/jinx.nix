# jinx -- spell-checking in prose buffers.  jinx compiles a C module against enchant
# and needs an en_US dictionary at runtime.  See ../emacs/lisp/init-jinx.el and
# cavekit-writing.md R2.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.jinx
  ];
  binaries = pkgs: [
    pkgs.enchant
    pkgs.hunspellDicts.en_US
  ];
}
