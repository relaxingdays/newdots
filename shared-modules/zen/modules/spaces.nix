{ ... }:
{
  programs.zen-browser.profiles.default = {
    spacesForce = true;
    spaces = {
      "Research" = {
        name = "Everything";
        id = "research";
        theme = {
          colors = [
            {
              red = 30;
              green = 30;
              blue = 46;
              algorithm = "floating";
              type = "explicit-lightness";
              lightness = 50;
            }
          ];
        };
      };
    };
  };
  programs.zen-browser.profiles.work = {
    spacesForce = true;
    spaces = {
      "School" = {
        name = "School";
        id = "school";
        theme = {
          colors = [
            {
              red = 30;
              green = 30;
              blue = 46;
              algorithm = "floating";
              type = "explicit-lightness";
              lightness = 50;
            }
          ];
        };
      };
      "Fun" = {
        name = "Fun";
        id = "fun";
        theme = {
          colors = [
            {
              red = 30;
              green = 30;
              blue = 46;
              algorithm = "floating";
              type = "explicit-lightness";
              lightness = 50;
            }
          ];
        };
      };
    };
  };
  programs.zen-browser.profiles.school = {
    spacesForce = true;
    spaces = {
      "Study" = {
        name = "Current";
        id = "study";
        theme = {
          colors = [
            {
              red = 30;
              green = 30;
              blue = 46;
              algorithm = "floating";
              type = "explicit-lightness";
              lightness = 50;
            }
          ];
        };
      };
      "Revision" = {
        name = "Revision";
        id = "revision";
        theme = {
          colors = [
            {
              red = 30;
              green = 30;
              blue = 46;
              algorithm = "floating";
              type = "explicit-lightness";
              lightness = 50;
            }
          ];
        };
      };
    };
  };
}
