{
  config,
  lib,
  pkgs,
  sources,
  ...
}:
let
  cfg = config.programs.neovim;

  neovim = pkgs.callPackage "${sources.neovim.src}/package.nix" { };

  extraPackages = with pkgs; [
    harper
    lua-language-server
    nil
    shellcheck
    vscode-langservers-extracted
  ];
in
{
  options.programs.neovim.enable = lib.mkEnableOption "neovim.";

  config = lib.mkIf cfg.enable {
    home.packages = [ neovim ] ++ extraPackages;
  };
}
