{
  config,
  lib,
  ...
}:
let
  cfg = config.features.wireless;
in
{
  options.features.wireless.enable = lib.mkEnableOption "wireless networking.";

  config = lib.mkIf config.networking.networkmanager.enable {
    networking = {
      networkmanager.wifi.backend = "iwd";
      wireless.iwd.enable = lib.mkIf (!cfg.enable) (lib.mkForce false);
      modemmanager.enable = cfg.enable;
    };
  };
}
