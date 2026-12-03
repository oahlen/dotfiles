{
  config,
  lib,
  ...
}:
let
  cfg = config.features.window-manager;
in
{
  options.features.window-manager.enable = lib.mkEnableOption "the preferred window manager.";

  config = lib.mkIf cfg.enable {
    programs = {
      ghostty.enable = true;
      noctalia.enable = true;
      umbriel.enable = true;
    };

    home.pathsToLink = [
      "/share/applications"
      "/share/icons"
    ];
  };
}
