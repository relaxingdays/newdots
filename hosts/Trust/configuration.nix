{ username, pkgs, ... }:
{
	nix.settings.experimental-features = ["nix-command flakes"];
  nixpkgs.config.allowUnfree = true;
	system.stateVersion = 5;
  system.primaryUser = "${username}";
	users.users."${username}" = {
		home = "/Users/${username}";
	};
  imports = [
    ./modules/system
    ./modules/security.nix
    ./modules/packages.nix
    ./modules/fish.nix
    ./modules/karabiner
    ../../shared-modules/aerospace
    ./modules/homebrew
  ];
}
