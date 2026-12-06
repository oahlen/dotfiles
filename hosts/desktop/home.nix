{
  pkgs,
  pkgs-unstable,
  ...
}:
{
  profiles = {
    desktop.enable = true;
  };

  features = {
    gaming.enable = true;
    window-manager.enable = true;
  };

  programs = {
    umbriel.settings.window_rule = [
      {
        match.app_id = "\\.[eE][xX][eE]$";
        vrr = "fullscreen";
      }
      {
        match.content_type = "game";
        vrr = "fullscreen";
      }
    ];
  };

  home = {
    packages = with pkgs; [
      bitwarden-cli
      customPackages.hytale-launcher
      keepassxc
      pastel
      pinta
      pkgs-unstable.tutanota-desktop
      spotify
    ];
  };
}
