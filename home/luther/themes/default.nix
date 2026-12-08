{ pkgs, vars, lib, ... }:

let
  hexToRgb = hex:
    let
      clean = lib.strings.removePrefix "#" hex;
      r = toString (lib.trivial.fromHexString (builtins.substring 0 2 clean));
      g = toString (lib.trivial.fromHexString (builtins.substring 2 2 clean));
      b = toString (lib.trivial.fromHexString (builtins.substring 4 2 clean));
    in
      "${r},${g},${b}";

  configuredKdeGlobals = pkgs.replaceVars ./kdeglobals {
    font = vars.font;
    iconTheme = vars.iconTheme;
    colorBgRgb = hexToRgb vars.colorBg;
    colorBgAltRgb = hexToRgb vars.colorBgAlt;
    colorSurfaceRgb = hexToRgb vars.colorSurface;
    colorBorderRgb = hexToRgb vars.colorBorder;
    colorBorderActive2Rgb = hexToRgb vars.colorBorderActive2;
    colorFgRgb = hexToRgb vars.colorFg;
    colorFgMutedRgb = hexToRgb vars.colorFgMuted;
    colorAccentRgb = hexToRgb vars.colorAccent;
    colorAccentFgRgb = hexToRgb vars.colorAccentFg;
    colorRedRgb = hexToRgb vars.colorRed;
    colorGreenRgb = hexToRgb vars.colorGreen;
    colorYellowRgb = hexToRgb vars.colorYellow;
    colorBlueRgb = hexToRgb vars.colorBlue;
    colorMagentaRgb = hexToRgb vars.colorMagenta;
  };

  matugenHyprlockTemplate = pkgs.replaceVars ./matugen/templates/hyprlock.conf {
    font = vars.font;
  };

  matugenSddmTemplate = pkgs.replaceVars ./matugen/templates/sddm-theme.conf {
    font = vars.font;
    fontSize = toString vars.fontSize;
    rounding = toString vars.rounding;
  };

  matugenKdeGlobalsTemplate = pkgs.replaceVars ./matugen/templates/kdeglobals {
    font = vars.font;
    iconTheme = vars.iconTheme;
  };
in
{
  home.packages = with pkgs; [
    matugen
    kdePackages.breeze
    kdePackages.breeze-icons
    kdePackages.qqc2-breeze-style
    kdePackages.breeze-gtk
    tela-circle-icon-theme
    adw-gtk3
    bibata-cursors
  ];

  # Force dark theme across all modern GTK/GNOME/Portal applications
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = vars.gtkTheme;
      icon-theme = vars.iconTheme;
      cursor-theme = vars.cursorTheme;
      cursor-size = vars.cursorSize;
      font-name = "${vars.font} ${toString (vars.fontSize - 1)}";
    };
  };

  # GTK Theme & Cursor Configuration
  gtk = {
    enable = true;
    theme = {
      name = vars.gtkTheme;
      package = pkgs.adw-gtk3;
    };
    iconTheme = {
      name = vars.iconTheme;
      package = pkgs.tela-circle-icon-theme;
    };
    cursorTheme = {
      name = vars.cursorTheme;
      package = pkgs.bibata-cursors;
      size = vars.cursorSize;
    };
    font = {
      name = vars.font;
      size = vars.fontSize - 1;
    };
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  # Qt / KDE Platform Theme & Color Scheme
  qt = {
    enable = true;
    platformTheme.name = "kde";
    style.name = "breeze";
  };

  # Session variables for dark theme, scaling, Flatpaks and KDE file picker
  home.sessionVariables = {
    GTK_THEME = vars.gtkTheme;
    QT_QPA_PLATFORMTHEME = "kde";
    QT_STYLE_OVERRIDE = "breeze";
    QT_SCALE_FACTOR = vars.qtScale or "1.25";
    GTK_USE_PORTAL = "1";
    XDG_DATA_DIRS = "$XDG_DATA_DIRS:/var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share";
  };

  # Cursor settings for Home-Manager
  home.pointerCursor = {
    enable = true;
    name = vars.cursorTheme;
    package = pkgs.bibata-cursors;
    size = vars.cursorSize;
    gtk.enable = true;
    x11.enable = true;
  };

  # Matugen Configuration & Templates
  xdg.configFile."matugen/config.toml".source = ./matugen/config.toml;
  xdg.configFile."matugen/templates/colors.lua".source = ./matugen/templates/colors.lua;
  xdg.configFile."matugen/templates/wayle.toml".source = ./matugen/templates/wayle.toml;
  xdg.configFile."matugen/templates/colors.conf".source = ./matugen/templates/colors.conf;
  xdg.configFile."matugen/templates/colors.rasi".source = ./matugen/templates/colors.rasi;
  xdg.configFile."matugen/templates/floorp-colors.css".source = ./matugen/templates/floorp-colors.css;
  xdg.configFile."matugen/templates/cava_config".source = ./matugen/templates/cava_config;
  xdg.configFile."matugen/templates/youtube-music.css".source = ./matugen/templates/youtube-music.css;
  xdg.configFile."matugen/templates/hyprlock.conf".source = matugenHyprlockTemplate;
  xdg.configFile."matugen/templates/sddm-theme.conf".source = matugenSddmTemplate;
  xdg.configFile."matugen/templates/kdeglobals".source = matugenKdeGlobalsTemplate;

  # Deploy static fallback KDE color scheme, YouTube Music CSS & Dolphin UI settings
  xdg.configFile."kdeglobals_default".source = configuredKdeGlobals;
  xdg.configFile."YouTube Music/matugen_default.css".source = ../apps/youtube-music.css;
  xdg.configFile."dolphinrc".source = ./dolphinrc;

  # Ensure dynamic Matugen output paths are regular writable files (not read-only store symlinks)
  # and regenerate colors from the active wallpaper upon activation
  home.activation.initDynamicTheme = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    ensure_writable() {
      local default_src="$1"
      local target="$2"
      mkdir -p "$(dirname "$target")"
      if [ -L "$target" ] || [ ! -f "$target" ] || [ "$(wc -l < "$target" 2>/dev/null || echo 0)" -lt 5 ]; then
        rm -f "$target"
        if [ -n "$default_src" ] && [ -f "$default_src" ]; then
          cp -L "$default_src" "$target"
          chmod 644 "$target"
        else
          touch "$target"
          chmod 644 "$target"
        fi
      fi
    }

    ensure_writable "$HOME/.config/hypr/colors_default.lua" "$HOME/.config/hypr/colors.lua"
    ensure_writable "$HOME/.config/hypr/hyprlock_default.conf" "$HOME/.config/hypr/hyprlock.conf"
    ensure_writable "$HOME/.config/wayle/config_default.toml" "$HOME/.config/wayle/config.toml"
    ensure_writable "$HOME/.config/kitty/colors_default.conf" "$HOME/.config/kitty/colors.conf"
    ensure_writable "$HOME/.config/rofi/colors_default.rasi" "$HOME/.config/rofi/colors.rasi"
    ensure_writable "$HOME/.config/kdeglobals_default" "$HOME/.config/kdeglobals"
    ensure_writable "$HOME/.config/kdeglobals_default" "$HOME/.local/share/color-schemes/Monochrome.colors"
    ensure_writable "$HOME/.config/cava/config_default" "$HOME/.config/cava/config"
    ensure_writable "" "$HOME/.floorp/default/chrome/colors.css"
    ensure_writable "$HOME/.config/YouTube Music/matugen_default.css" "$HOME/.config/YouTube Music/matugen.css"

    # Ensure YouTube Music config.json loads matugen.css custom theme
    YTM_CFG="$HOME/.config/YouTube Music/config.json"
    YTM_CSS="$HOME/.config/YouTube Music/matugen.css"
    mkdir -p "$HOME/.config/YouTube Music"
    if [ ! -f "$YTM_CFG" ]; then
      printf '{\n  "options": {\n    "themes": [\n      "%s"\n    ]\n  }\n}\n' "$YTM_CSS" > "$YTM_CFG"
    else
      ${pkgs.jq}/bin/jq --arg css "$YTM_CSS" '.options.themes = ((.options.themes // []) | if index($css) then . else . + [$css] end)' "$YTM_CFG" > "$YTM_CFG.tmp" && mv -f "$YTM_CFG.tmp" "$YTM_CFG"
    fi

    # Re-apply Matugen palette from current or default wallpaper so template updates take effect immediately
    WALL=""
    if [ -f "$HOME/.cache/current_wallpaper" ]; then
      WALL="$(cat "$HOME/.cache/current_wallpaper" 2>/dev/null || true)"
    fi
    if [ -z "$WALL" ] || [ ! -f "$WALL" ]; then
      for candidate in \
        "$HOME/${vars.flakeDir or "Projects/nixos-config"}/wallpapers/default.jpg" \
        "$HOME/${vars.flakeDir or "Projects/nixos-config"}/wallpapers/default.png" \
        "$HOME/Projects/nixos-config/wallpapers/default.jpg" \
        "$HOME/nixos-config/wallpapers/default.jpg" \
        "$HOME/dotfiles/wallpapers/default.jpg"; do
        if [ -f "$candidate" ]; then
          WALL="$candidate"
          break
        fi
      done
    fi

    if [ -n "$WALL" ] && [ -f "$WALL" ]; then
      if [ -d /var/lib/sddm-theme ] && [ -w /var/lib/sddm-theme ]; then
        case "''${WALL,,}" in
          *.jpg|*.jpeg|*.png)
            cp -f "$WALL" /var/lib/sddm-theme/wallpaper.jpg 2>/dev/null || true
            ;;
          *)
            ${pkgs.imagemagick}/bin/magick "$WALL" /var/lib/sddm-theme/wallpaper.jpg 2>/dev/null || cp -f "$WALL" /var/lib/sddm-theme/wallpaper.jpg 2>/dev/null || true
            ;;
        esac
        chmod 0644 /var/lib/sddm-theme/wallpaper.jpg 2>/dev/null || true
      fi

      SAT=$(${pkgs.imagemagick}/bin/magick "$WALL" -resize 50x50 -colorspace HSL -channel g -separate +channel -format "%[fx:mean]" info: 2>/dev/null || echo "0.5")
      if ${pkgs.gawk}/bin/awk "BEGIN {exit !($SAT < 0.05)}"; then
        ${pkgs.matugen}/bin/matugen image "$WALL" -m dark -t scheme-monochrome --source-color-index 0 --fallback-color "#ffffff" >/dev/null 2>&1 || true
      else
        ${pkgs.matugen}/bin/matugen image "$WALL" -m dark -t scheme-tonal-spot --source-color-index 0 --fallback-color "#89b4fa" >/dev/null 2>&1 || true
      fi
    fi

    # Reload Hyprland config if inside active session
    for hypr_dir in "/run/user/$(id -u)/hypr"/*; do
      if [ -S "$hypr_dir/.socket2.sock" ]; then
        export HYPRLAND_INSTANCE_SIGNATURE="$(basename "$hypr_dir")"
        export XDG_RUNTIME_DIR="/run/user/$(id -u)"
        ${pkgs.hyprland}/bin/hyprctl reload >/dev/null 2>&1 || true
        break
      fi
    done
  '';
}
