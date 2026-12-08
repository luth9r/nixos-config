# Personal Desktop, Communication, Office & Development Applications
{ pkgs, vars, ... }:

let
  dotnet-combined = with pkgs.dotnetCorePackages; combinePackages [
    sdk_8_0
    sdk_9_0
    sdk_10_0
  ];
in
{
  imports = [
    ./floorp.nix
    ./vscode.nix
  ];

  home.packages = with pkgs; [
    # Communication, Media & Productivity
    materialgram
    pear-desktop
    thunderbird
    notion-electron
    zoom-us

    # Development & IDEs
    jetbrains.rider
    dbeaver-bin
    insomnia
    dotnet-combined
    csharpier
    nodejs_22
    pnpm
    bun
    nil
    biome
    zig
    zls

    # Office Suite (Modern LibreOffice with Qt6/Breeze/Tabbed UI)
    libreoffice-stable
    hunspell
    hunspellDicts.en_US
    hunspellDicts.ru_RU
    hunspellDicts.uk_UA

    # Container Management CLI
    lazydocker

    # Windows compatibility
    wineWow64Packages.stable
    winetricks
  ];

  # Environment variables for .NET & development
  home.sessionVariables = {
    DOTNET_ROOT = "${dotnet-combined}";
  };
  home.sessionPath = [
    "$HOME/.dotnet/tools"
  ];

  # Set VS Code as default Git editor
  programs.git.settings.core.editor = "code --wait";
}
