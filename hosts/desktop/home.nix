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
    umbriel.settings.output.DP-2.vrr = "fullscreen";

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
