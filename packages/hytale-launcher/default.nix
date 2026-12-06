{
  buildFHSEnv,
  fetchurl,
  lib,
  makeDesktopItem,
  pkgs,
  runCommand,
  symlinkJoin,
  writeShellScript,
  ...
}:
let
  # Source from https://github.com/TNAZEP/HytaleLauncherFlake

  # Runtime dependencies for the Tauri/WebKit-based launcher
  runtimeDeps = with pkgs; [
    glib
    gtk3
    webkitgtk_4_1
    gdk-pixbuf
    libsoup_3
    cairo
    pango
    harfbuzz
    atk
    openssl
    zlib
    icu
    libGL
  ];

  # FHS environment that downloads launcher at runtime
  hytale-launcher-fhs = buildFHSEnv {
    name = "hytale-launcher";

    targetPkgs =
      pkgs:
      runtimeDeps
      ++ (with pkgs; [
        # Additional runtime deps
        libX11
        libXcursor
        libXrandr
        libXi
        libxcb
        libxkbcommon
        mesa
        vulkan-loader
        alsa-lib
        pulseaudio
        dbus
        gsettings-desktop-schemas
        glib
        hicolor-icon-theme
        adwaita-icon-theme
        icu
        libGL
        # Tools for downloading and patching
        curl
        unzip
        patchelf
      ]);

    profile = ''
      export SDL_VIDEODRIVER=x11

      export GDK_BACKEND=x11
      export WEBKIT_DISABLE_COMPOSITING_MODE=1
      export XDG_DATA_DIRS="${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}:$XDG_DATA_DIRS"
    '';

    runScript = writeShellScript "hytale-launcher-wrapper" ''
      set -e

      # Force temp dir to be on the same file system
      export TMPDIR="$HOME/.local/share/Hytale/tmp"
      mkdir -p "$TMPDIR"

      LAUNCHER_DIR="$HOME/.local/share/hytale-launcher"
      LAUNCHER_BIN="$LAUNCHER_DIR/hytale-launcher"
      DOWNLOAD_URL="https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.zip"

      # Create launcher directory
      mkdir -p "$LAUNCHER_DIR"

      # Download and set up launcher if it doesn't exist
      if [ ! -f "$LAUNCHER_BIN" ]; then
        echo "Downloading Hytale Launcher..."
        TEMP_DIR=$(mktemp -d)
        trap "rm -rf $TEMP_DIR" EXIT

        curl -L -o "$TEMP_DIR/launcher.zip" "$DOWNLOAD_URL"
        unzip -o "$TEMP_DIR/launcher.zip" -d "$TEMP_DIR"
        mv "$TEMP_DIR/hytale-launcher" "$LAUNCHER_BIN"
        chmod +x "$LAUNCHER_BIN"

        echo "Hytale Launcher installed successfully!"
      fi

      # Run from mutable location (allows self-updates)
      cd "$LAUNCHER_DIR"
      exec "$LAUNCHER_BIN" "$@"
    '';

    meta = {
      description = "Hytale Game Launcher";
      homepage = "https://hytale.com";
      license = lib.licenses.unfree;
      platforms = [ "x86_64-linux" ];
      mainProgram = "hytale-launcher";
    };
  };

  # Desktop entry file
  desktopItem = makeDesktopItem {
    name = "hytale-launcher";
    desktopName = "Hytale Launcher";
    comment = "Official Hytale Game Launcher";
    exec = "hytale-launcher";
    icon = "hytale-launcher";
    terminal = false;
    type = "Application";
    categories = [ "Game" ];
    keywords = [
      "hytale"
      "game"
      "launcher"
    ];
  };

  # Fetch the Hytale icon
  hytaleIcon = fetchurl {
    url = "https://hytale.com/images/apple-touch-icon.png";
    hash = "sha256-di1FLWYc9NE9C0pNi420uAOj9RR+MbCjAjZguw9YqDs=";
  };

  hytaleIconPng = runCommand "hytale-launcher-icon" { } ''
    install -Dm644 ${hytaleIcon} $out/hytale-launcher.png
  '';

  # Final package with desktop integration
  hytale-launcher = symlinkJoin {
    name = "hytale-launcher";
    paths = [
      hytale-launcher-fhs
      desktopItem
    ];
    postBuild = ''
      mkdir -p $out/share/icons/hicolor/256x256/apps
      cp ${hytaleIconPng}/hytale-launcher.png $out/share/icons/hicolor/256x256/apps/hytale-launcher.png

      mkdir -p $out/share/pixmaps
      cp ${hytaleIconPng}/hytale-launcher.png $out/share/pixmaps/hytale-launcher.png
    '';
  };

in
hytale-launcher
