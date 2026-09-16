# workspaces -- per-project workspaces via tabspaces over the built-in tab-bar.
# Window-prefix keys (C-SPC S/K/r) self-register into keybinds' my/window-map.
# See ../emacs/lisp/init-workspaces.el and cavekit-tooling.md R2.
{
  enable = true;
  deps = [ ];
  packages = epkgs: [
    epkgs.tabspaces
  ];
}
