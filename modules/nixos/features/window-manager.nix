{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.features.window-manager;
in
{
  options.features.window-manager.enable = lib.mkEnableOption "the preferred window manager and related desktop components.";

  config = lib.mkIf cfg.enable {
    services = {
      displayManager.noctalia-greeter = {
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

      dbus.enable = true;
      gnome.gnome-keyring.enable = true;
    };

    programs = {
      umbriel.enable = true;

      noctalia = {
        enable = true;
        systemd.enable = true;
      };
    };

    environment.systemPackages = with pkgs; [
      adwaita-icon-theme
      hyprpicker
      libnotify
      luciole
      wf-recorder
      wl-clipboard
      xdg-utils
    ];
  };
}
