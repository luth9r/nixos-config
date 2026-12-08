{ pkgs, vars, ... }:

let
  configuredTheme = pkgs.replaceVars ./theme.conf.user {
    font = vars.font;
    fontSize = toString vars.fontSize;
    rounding = toString vars.rounding;
    colorBg = vars.colorBg;
    colorBgAlt = vars.colorBgAlt;
    colorSurface = vars.colorSurface;
    colorBorder = vars.colorBorder;
    colorFg = vars.colorFg;
    colorFgMuted = vars.colorFgMuted;
    colorAccent = vars.colorAccent;
    colorAccentFg = vars.colorAccentFg;
    colorWarning = vars.colorWarning;
  };

  sddm-astronaut = (pkgs.sddm-astronaut.override {
    embeddedTheme = "astronaut";
  }).overrideAttrs (oldAttrs: {
    # Link theme configuration and background image to writable state directory (/var/lib/sddm-theme)
    installPhase = oldAttrs.installPhase + ''
      chmod -R u+w $out/share/sddm/themes/sddm-astronaut-theme/
      ln -sf /var/lib/sddm-theme/theme.conf $out/share/sddm/themes/sddm-astronaut-theme/theme.conf
      ln -sf /var/lib/sddm-theme/theme.conf $out/share/sddm/themes/sddm-astronaut-theme/theme.conf.user
      ln -sf /var/lib/sddm-theme/theme.conf $out/share/sddm/themes/sddm-astronaut-theme/Themes/astronaut.conf
      ln -sf /var/lib/sddm-theme/theme.conf $out/share/sddm/themes/sddm-astronaut-theme/Themes/astronaut.conf.user
      ln -sf /var/lib/sddm-theme/wallpaper.jpg \
        $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/wallpaper.jpg
    '';
  });
in
{
  environment.systemPackages = with pkgs; [
    sddm-astronaut
    bibata-cursors
  ];

  # Ensure writable runtime directory for dynamic SDDM wallpaper & Matugen palette
  systemd.tmpfiles.rules = [
    "d /var/lib/sddm-theme 0775 ${vars.username} users -"
    "C /var/lib/sddm-theme/theme.conf 0664 ${vars.username} users - ${configuredTheme}"
    "z /var/lib/sddm-theme/theme.conf 0664 ${vars.username} users -"
    "C /var/lib/sddm-theme/wallpaper.jpg 0664 ${vars.username} users - ${../../../wallpapers/default.jpg}"
    "z /var/lib/sddm-theme/wallpaper.jpg 0664 ${vars.username} users -"
  ];

  system.activationScripts.sddmDynamicTheme = ''
    mkdir -p /var/lib/sddm-theme
    if [ ! -f /var/lib/sddm-theme/theme.conf ] || [ -L /var/lib/sddm-theme/theme.conf ]; then
      rm -f /var/lib/sddm-theme/theme.conf
      cp -f ${configuredTheme} /var/lib/sddm-theme/theme.conf
    fi
    if [ ! -f /var/lib/sddm-theme/wallpaper.jpg ] || [ -L /var/lib/sddm-theme/wallpaper.jpg ]; then
      rm -f /var/lib/sddm-theme/wallpaper.jpg
      cp -f ${../../../wallpapers/default.jpg} /var/lib/sddm-theme/wallpaper.jpg
    fi
    chown -R ${vars.username}:users /var/lib/sddm-theme
    chmod 0775 /var/lib/sddm-theme
    chmod 0664 /var/lib/sddm-theme/theme.conf /var/lib/sddm-theme/wallpaper.jpg
  '';

  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;
    wayland = {
      enable = true;
      compositor = "kwin";
    };
    extraPackages = with pkgs; [
      sddm-astronaut
      bibata-cursors
      kdePackages.breeze
      kdePackages.qtimageformats
      kdePackages.qtmultimedia
      kdePackages.qtsvg
      kdePackages.qtvirtualkeyboard
    ];
    theme = "sddm-astronaut-theme";
    settings.Theme = {
      CursorTheme = vars.cursorTheme;
      CursorSize = toString vars.cursorSize;
    };
  };
}
