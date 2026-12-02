{ pkgs, ... }:
let
  set-resolution-2k = pkgs.writeShellScriptBin "set-resolution-2k" ''
    umbriel config set output.eDP-1.mode 1920x1200@60
    umbriel config set output.eDP-1.scale 1.0
    notify-send "Monitor" "Resolution set 1920x1200\nScaling set to 1.0"
  '';

  set-resolution-4k = pkgs.writeShellScriptBin "set-resolution-4k" ''
    umbriel config set output.eDP-1.mode 3840x2400@60
    umbriel config set output.eDP-1.scale 2.0
    notify-send "Monitor" "Resolution set 3840x2400\nScaling set to 2.0"
  '';
in
{
  profiles = {
    desktop.enable = true;
  };

  features = {
    window-manager.enable = true;
  };

  programs = {
    umbriel.settings.output.eDP-1.scale = 2.0;

    rbw.enable = true;
  };

  home = {
    packages = with pkgs; [
      pinta
      set-resolution-2k
      set-resolution-4k
    ];
  };
}
