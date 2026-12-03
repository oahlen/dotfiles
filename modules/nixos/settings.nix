{
  lib,
  pkgs,
  ...
}:
{
  # Boot settings
  boot = {
    kernel.sysctl = {
      "vm.swappiness" = 10;
      "vm.vfs_cache_pressure" = 50;
      "vm.max_map_count" = 16777216;
    };

    loader.efi.canTouchEfiVariables = true;
  };

  # Hardware settings
  hardware = {
    enableAllFirmware = true;
    enableRedistributableFirmware = true;
  };

  # Timezone
  time.timeZone = "Europe/Stockholm";

  # Input settings
  console.keyMap = "sv-latin1";

  # Internationalization
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "sv_SE.UTF-8";
      LC_IDENTIFICATION = "sv_SE.UTF-8";
      LC_MEASUREMENT = "sv_SE.UTF-8";
      LC_MONETARY = "sv_SE.UTF-8";
      LC_NAME = "sv_SE.UTF-8";
      LC_NUMERIC = "sv_SE.UTF-8";
      LC_PAPER = "sv_SE.UTF-8";
      LC_TELEPHONE = "sv_SE.UTF-8";
      LC_TIME = "sv_SE.UTF-8";
    };
    inputMethod.enable = false;
  };

  # Nix settings

  # Enable if nixpkgs.pkgs is not set
  # nixpkgs.config.allowUnfree = true;

  nix = {
    channel.enable = false;

    settings = {
      auto-optimise-store = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      flake-registry = "";
      use-xdg-base-directories = true;
    };

    extraOptions = ''
      keep-outputs = true
      keep-derivations = true
    '';

    gc = {
      automatic = true;
      dates = "daily";
      options = "--delete-older-than 7d";
      user = true;
    };
  };

  # Systemd settings
  services.journald.settings.Journal.SystemMaxUse = "100M";

  environment = {
    variables.NIX_PATH = lib.mkForce "nixpkgs=${builtins.storePath pkgs.path}";

    sessionVariables.NIXOS_OZONE_WL = "1";

    systemPackages = with pkgs; [
      curl
      just # For running tasks in dotfiles
      neovim-unwrapped
      unzip
      wget
      zip
    ];

    # Global environment variables
    variables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
  };

  # Essential programs
  programs = {
    git.enable = true;
  };

  # General overrides
  programs.command-not-found.enable = false;
  networking.networkmanager.wifi.backend = "iwd";
}
