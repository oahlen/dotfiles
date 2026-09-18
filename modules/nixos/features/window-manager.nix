{
  config,
  lib,
  ...
}:
let
  cfg = config.features.window-manager;
in
{
  options.features.window-manager.enable = lib.mkEnableOption "the preferred window manager and related desktop components.";

  config = lib.mkIf cfg.enable {
    users.groups = {
      audio.members = config.primaryUsers;
      networkmanager.members = config.primaryUsers;
      video.members = config.primaryUsers;
    };

    services = {
      displayManager = {
        noctalia-greeter = {
          enable = true;

          settings = {
            cursor = {
              size = 24;
              theme = "Adwaita";
            };

            keyboard = {
              layout = "us";
            };

            output.scale = 1.0;
          };
        };
      };

      dbus.enable = true;
    };

    programs = {
      umbriel.enable = true;

      noctalia = {
        enable = true;
        systemd.enable = true;
      };
    };
  };
}
