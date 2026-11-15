{ lib }:
let
  mkTheme =
    palette: with palette; {
      foreground = fg1;
      background = bg0;
      surface-variant = bg1;

      inherit
        black
        red
        green
        yellow
        blue
        purple
        cyan
        orange
        ;

      white = fg1;

      bright-black = grey;
      bright-red = red;
      bright-green = green;
      bright-yellow = yellow;
      bright-blue = blue;
      bright-purple = purple;
      bright-cyan = cyan;
      bright-white = fg2;

      statusline = {
        foreground = fg2;
        background = statusline_bg;
        inactive = bg2;
        accent = blue;
      };

      selection = {
        foreground = fg2;
        background = bg2;
        highlight = orange;
      };

      diff = {
        added_bg = diff_add_bg;
        deleted_bg = diff_delete_bg;
      };

      overview = palette.statusline_bg;
    };

  readPalette = path: builtins.fromJSON (builtins.readFile path);
in
lib.mapAttrs (name: _: {
  dark = mkTheme (readPalette ./${name}/dark-palette.json);
  light = mkTheme (readPalette ./${name}/light-palette.json);
}) (lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./.))
