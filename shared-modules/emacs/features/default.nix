# Feature registry — assembled from an EXPLICIT, manual imports list.
#
# Each feature is registered by name below. There is NO directory auto-scan: a
# feature whose file exists in this directory but is NOT listed here is simply
# not part of the registry (and thus never enabled or loaded).
#
# To add a feature (two edits total):
#   1. Create features/<name>.nix
#   2. Add `<name> = import ./<name>.nix;` to the list below
#
# Feature file schema (features/<name>.nix):
#   enable   : bool                 -- whether this feature is active
#   deps     : [ "<feature-name>" ] -- feature names this one requires (default [])
#   packages : epkgs: [ ... ]       -- Emacs packages Nix installs when enabled
#   binaries : pkgs:  [ ... ]       -- non-Emacs binaries (LSP servers, CLI tools),
#                                      optional; default []; deduplicated across
#                                      enabled features into home.packages
#
# The attribute name MUST match the filename and the Elisp module
# lisp/init-<name>.el.
{
  # Foundation
  completion = import ./completion.nix;
  editing = import ./editing.nix;
  evil = import ./evil.nix;
  appearance = import ./appearance.nix;
  dired = import ./dired.nix;
  keybinds = import ./keybinds.nix;

  # Programming
  eglot = import ./eglot.nix;
  treesit = import ./treesit.nix;
  magit = import ./magit.nix;
  devshell = import ./devshell.nix;
  lang-nix = import ./lang-nix.nix;
  lang-elisp = import ./lang-elisp.nix;
  lang-typst = import ./lang-typst.nix;

  # Note-taking
  org = import ./org.nix;
  org-roam = import ./org-roam.nix;
  org-typst = import ./org-typst.nix;

  # Writing
  pdf-tools = import ./pdf-tools.nix;
  jinx = import ./jinx.nix;
  olivetti = import ./olivetti.nix;
  tempel = import ./tempel.nix;

  # Polish
  nerd-icons = import ./nerd-icons.nix;
  helpful = import ./helpful.nix;
  vundo = import ./vundo.nix;
  completion-extras = import ./completion-extras.nix;

  # Tooling
  vterm = import ./vterm.nix;
  workspaces = import ./workspaces.nix;

  # UI presentation
  ui-popups = import ./ui-popups.nix;

  # Visuals
  typography = import ./typography.nix;
  org-modern = import ./org-modern.nix;

  # Browsing
  browsing = import ./browsing.nix;
}
