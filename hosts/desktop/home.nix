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

    rbw.enable = true;
  };

  home = {
    packages = with pkgs; [
      customPackages.hytale-launcher
      keepassxc
      pastel
      pinta
      pkgs-unstable.tutanota-desktop
      spotify
    ];
  };
}
