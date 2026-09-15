# keybinds -- the central keybinding scheme: SPC leader taxonomy + which-key
# group labels, the C-SPC window-management prefix + C-hjkl windmove nav
# (GUI-only), and the built-in-command leader groups.  Leader/localleader INFRA
# lives in the evil feature; this feature only uses it.  No extra package (general
# comes from evil; windmove/project.el/which-key are built in).
# See ../emacs/lisp/init-keybinds.el and cavekit-keybinds.md.
{
  enable = true;
  deps = [ "evil" ];
  packages = epkgs: [ ];
}
