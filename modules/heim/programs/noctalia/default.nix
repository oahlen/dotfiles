{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.programs.noctalia;

  toml = pkgs.formats.toml { };

  mkPalette = import ./palette.nix;

  palettes = lib.mapAttrs (
    _: lib.mapAttrs (_: variant: mkPalette { inherit variant; })
  ) config.colorschemes;

  toggle-theme-mode = pkgs.writeShellScriptBin "toggle-theme-mode" ''
    set -euo pipefail
    noctalia msg theme-mode-toggle
    heim-activate --variant "$(noctalia msg theme-mode-get)"
  '';

  conf = {
    bar.default = {
      center = [
        "clock"
        "media"
      ];
      concave_edge_corners = false;
      end = [
        "keyboard_layout"
        "notifications"
        "clipboard"
        "network"
        "bluetooth"
        "volume"
        "brightness"
        "battery"
        "control-center"
        "session"
      ];
      font_weight = 400;
      margin_edge = 8;
      margin_ends = 8;
      padding = 12;
      radius = 8;
      shadow = false;
      start = [
        "launcher"
        "workspaces"
      ];
      thickness = 32;
      widget_spacing = 8;
    };

    control_center = {
      width = 800;

      calendar.show_week_numbers = true;
    };

    desktop_widgets.enabled = false;

    idle = {
      behavior_order = [
        "lock"
        "screen-off"
        "lock-and-suspend"
      ];

      behavior = {
        lock = {
          action = "lock";
          enabled = true;
          timeout = 600.0;
        };

        lock-and-suspend = {
          action = "lock_and_suspend";
          enabled = true;
          timeout = 1800.0;
        };

        screen-off = {
          action = "screen_off";
          enabled = true;
          timeout = 900.0;
        };
      };
    };

    nightlight = {
      enabled = true;
      temperature_night = 5000;
    };

    shell = {
      polkit_agent = true;
      animation.enabled = false;
      launcher.show_icons = false;
      panel.control_center_placement = "floating";
    };

    theme = {
      custom_palette = config.colorscheme.name;
      source = "custom";
    };

    wallpaper = {
      directory = "${config.home.directory}/Pictures/Wallpapers";
      default.path = "${config.home.directory}/Pictures/Wallpapers/buck.jpg";
    };

    widget = {
      clock.format = "{:%d %B %H:%M}";
      workspaces.style = "minimal";
    };
  };
in
{
  options.programs.noctalia.enable = lib.mkEnableOption "noctalia.";

  config = lib.mkIf cfg.enable {
    home.packages = [ toggle-theme-mode ];

    xdg.config.files = {
      "noctalia/config.toml".source = toml.generate "config.toml" conf;
    }
    // lib.mapAttrs' (
      name: palette:
      lib.nameValuePair "noctalia/palettes/${name}.json" { text = lib.generators.toJSON { } palette; }
    ) palettes;
  };
}
