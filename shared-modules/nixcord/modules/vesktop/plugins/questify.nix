{ ... }:
{
  programs.nixcord.config.plugins.questify = {
    enable = true;
    allowChangingDangerousSettings = true;
    autoCompleteQuestTypes = { ACHIEVEMENT_IN_ACTIVITY = false;
      PLAY_ACTIVITY = true;
      PLAY_ON_DESKTOP = true;
      PLAY_ON_PLAYSTATION = false;
      PLAY_ON_XBOX = false;
      WATCH_VIDEO = true;
      WATCH_VIDEO_ON_MOBILE = true;
    };
    makeMobileVideoQuestsDesktopCompatible = true;
  };
}
