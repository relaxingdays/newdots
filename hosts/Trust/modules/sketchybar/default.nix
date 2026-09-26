{ pkgs, config, ... }:
{
  programs.sketchybar = {
    enable = true;
  };
  home.packages = with pkgs; [
    sbarlua
  ];
  xdg.configFile."sketchybar".source = ./sketchybar;
}
