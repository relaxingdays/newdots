{ ... }:
{
  programs.nixcord.vesktop = {
    enable = true;
    useSystemVencord = false;
  };

  imports = [
    ../shared/theme.nix
    ./plugins/callTimer.nix
    ./plugins/expressionCloner.nix
    ./plugins/messageLogger.nix
    #./plugins/questify.nix
  ];
}
