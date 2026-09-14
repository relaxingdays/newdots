{ inputs, config, self, lib, pkgs, ... }:
let
  # Feature registry (manual imports) + pure resolver (filter, validate, order).
  features = import ./features;
  resolved = import ./features/resolve.nix { inherit lib features; };

  # The config root Emacs sees as ~/.config/emacs. ONLY config files live here;
  # flake.nix, default.nix, .cavekit/ and context/ stay out of it.
  configRoot = "${self}/shared-modules/emacs/emacs";

  mkLink = config.lib.file.mkOutOfStoreSymlink;
in
{
  nixpkgs.overlays = [ inputs.emacs-overlay.overlays.default ];

  programs.emacs = {
    enable = true;
    # Union of enabled features' packages, declaratively (Nix-managed).
    extraPackages = epkgs: resolved.packages epkgs;
  };

  # Non-Emacs binaries (LSP servers, CLI tools) declared by enabled features via
  # their `binaries` field, deduplicated. Merges with any other module's
  # home.packages. Toggling a feature that declares binaries requires a rebuild.
  home.packages = resolved.binaries pkgs;

  # Per-piece out-of-store symlinks: editing these files takes effect without a
  # home-manager rebuild (live-edit). A whole-directory symlink is NOT used
  # because it cannot host the generated enabled-features.el below.
  xdg.configFile."emacs/init.el".source = mkLink "${configRoot}/init.el";
  xdg.configFile."emacs/early-init.el".source = mkLink "${configRoot}/early-init.el";
  xdg.configFile."emacs/lisp".source = mkLink "${configRoot}/lisp";

  # Nix-generated, dependency-ordered enabled-features list (managed file).
  # Consumed by the module loader in init.el. Toggling a feature's enable/deps
  # changes this file and therefore requires `home-manager switch`.
  xdg.configFile."emacs/enabled-features.el".text = resolved.listFileText;
}
