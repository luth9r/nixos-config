{ pkgs, vars, ... }:

{
  imports = [
    ./wm/hyprland
    ./bar/wayle
    ./launcher/rofi
    ./terminal/kitty
    ./terminal/micro
    ./terminal/zap
    ./media/shell/fish.nix
    ./media/shell/tools.nix
    ./themes
    ./media
    ./apps
  ];

  # User information parameterized from vars.nix
  home.username = vars.username;
  home.homeDirectory = "/home/${vars.username}";

  # Enable XDG user directories & MIME application associations
  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      createDirectories = true;
    };

    # Default file-association handlers and context menu associations for Dolphin
    mimeApps = {
      enable = true;
      defaultApplications = {
        # Directories
        "inode/directory" = [ "org.kde.dolphin.desktop" ];

        # Text & Code
        "text/plain" = [ "code.desktop" "micro.desktop" ];
        "text/markdown" = [ "code.desktop" "micro.desktop" ];
        "application/json" = [ "code.desktop" "micro.desktop" ];
        "application/x-yaml" = [ "code.desktop" "micro.desktop" ];
        "application/x-shellscript" = [ "code.desktop" "micro.desktop" ];
        "application/xml" = [ "code.desktop" ];
        "text/html" = [ "floorp.desktop" ];

        # Images
        "image/png" = [ "org.gnome.Loupe.desktop" ];
        "image/jpeg" = [ "org.gnome.Loupe.desktop" ];
        "image/gif" = [ "org.gnome.Loupe.desktop" ];
        "image/webp" = [ "org.gnome.Loupe.desktop" ];
        "image/svg+xml" = [ "org.gnome.Loupe.desktop" "floorp.desktop" ];

        # Video & Audio
        "video/mp4" = [ "mpv.desktop" ];
        "video/x-matroska" = [ "mpv.desktop" ];
        "video/webm" = [ "mpv.desktop" ];
        "audio/mpeg" = [ "mpv.desktop" ];
        "audio/flac" = [ "mpv.desktop" ];
        "audio/ogg" = [ "mpv.desktop" ];
        "audio/wav" = [ "mpv.desktop" ];

        # Documents & PDFs
        "application/pdf" = [ "floorp.desktop" ];

        # Archives
        "application/zip" = [ "org.kde.ark.desktop" ];
        "application/x-tar" = [ "org.kde.ark.desktop" ];
        "application/x-7z-compressed" = [ "org.kde.ark.desktop" ];
        "application/x-compressed-tar" = [ "org.kde.ark.desktop" ];
        "application/x-gzip" = [ "org.kde.ark.desktop" ];
        "application/x-bzip2" = [ "org.kde.ark.desktop" ];
        "application/x-xz" = [ "org.kde.ark.desktop" ];
        "application/x-rar" = [ "org.kde.ark.desktop" ];

        # Web Links, Mail & Terminal
        "x-scheme-handler/http" = [ "floorp.desktop" ];
        "x-scheme-handler/https" = [ "floorp.desktop" ];
        "x-scheme-handler/about" = [ "floorp.desktop" ];
        "x-scheme-handler/unknown" = [ "floorp.desktop" ];
        "x-scheme-handler/mailto" = [ "thunderbird.desktop" ];
        "message/rfc822" = [ "thunderbird.desktop" ];
        "x-scheme-handler/terminal" = [ "kitty.desktop" ];
      };

      associations.added = {
        # Text & Code
        "text/plain" = [ "code.desktop" "micro.desktop" ];
        "text/markdown" = [ "code.desktop" "micro.desktop" ];
        "application/json" = [ "code.desktop" "micro.desktop" ];
        "application/x-yaml" = [ "code.desktop" "micro.desktop" ];
        "application/x-shellscript" = [ "code.desktop" "micro.desktop" ];

        # Images
        "image/png" = [ "org.gnome.Loupe.desktop" ];
        "image/jpeg" = [ "org.gnome.Loupe.desktop" ];
        "image/gif" = [ "org.gnome.Loupe.desktop" ];
        "image/webp" = [ "org.gnome.Loupe.desktop" ];
        "image/svg+xml" = [ "org.gnome.Loupe.desktop" "floorp.desktop" ];

        # Video & Audio
        "video/mp4" = [ "mpv.desktop" ];
        "video/x-matroska" = [ "mpv.desktop" ];
        "video/webm" = [ "mpv.desktop" ];
        "audio/mpeg" = [ "mpv.desktop" ];
        "audio/flac" = [ "mpv.desktop" ];
        "audio/ogg" = [ "mpv.desktop" ];
        "audio/wav" = [ "mpv.desktop" ];

        # Documents & PDFs
        "application/pdf" = [ "floorp.desktop" ];

        # Archives
        "application/zip" = [ "org.kde.ark.desktop" ];
        "application/x-tar" = [ "org.kde.ark.desktop" ];
        "application/x-7z-compressed" = [ "org.kde.ark.desktop" ];
        "application/x-compressed-tar" = [ "org.kde.ark.desktop" ];
        "application/x-gzip" = [ "org.kde.ark.desktop" ];
        "application/x-bzip2" = [ "org.kde.ark.desktop" ];
        "application/x-xz" = [ "org.kde.ark.desktop" ];
        "application/x-rar" = [ "org.kde.ark.desktop" ];
      };
    };
  };

  # Let Home Manager install and manage itself
  programs.home-manager.enable = true;

  # Home Manager release state version
  home.stateVersion = "26.05";
}
