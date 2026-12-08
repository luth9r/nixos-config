# Centralized User & Rice Configuration Variables
# Edit this file to customize your identity, preferences, and rice settings.

{
  # User Profile & Identity
  username = "luther";                  # System user account name
  name = "luth9r";                      # Display name / Git author name
  email = "dzadan73@gmail.com";         # Git email & notification address
  hostname = "nixos";                   # Hostname of the system

  # Desktop Environment Preferences
  terminal = "kitty";
  shell = "fish";
  editor = "code";
  fileManager = "dolphin";
  browser = "floorp";

  # Relative path to your dotfiles flake directory inside $HOME
  flakeDir = "Projects/nixos-config";

  # Device form-factor: set to false to hide battery indicator on desktop
  isLaptop = true;

  # Hardware & Graphics Driver Selection
  # Options:
  #   - "hybrid-amd-nvidia"   : AMD CPU + NVIDIA dGPU laptop (e.g. Lenovo IdeaPad/Legion, ASUS ROG AMD)
  #   - "hybrid-intel-nvidia" : Intel CPU + NVIDIA dGPU laptop (e.g. Dell XPS, ASUS Intel)
  #   - "nvidia"              : Single NVIDIA GPU desktop
  #   - "amd"                 : Pure AMD GPU (Mesa RADV / Radeon RX / Ryzen APU)
  #   - "intel"               : Pure Intel GPU (Intel Iris Xe / Arc / UHD Graphics)
  #   - "vm"                  : Virtual Machine (QEMU/KVM, VirtualBox)
  gpuDriver = "hybrid-amd-nvidia";

  # PCI Bus IDs for NVIDIA Hybrid Laptops (run `lspci | grep -E "VGA|3D"` to check yours)
  nvidiaBusId = "PCI:1:0:0";
  amdgpuBusId = "PCI:6:0:0";
  intelBusId = "PCI:0:2:0";

  # Keyboard & Input Preferences
  kbLayout = "us,ru,ua";                # Keyboard layouts (comma-separated: "us,ru,ua", "us,pl", etc.)
  kbVariant = "";                       # Keyboard layout variants (optional)
  kbOptions = "grp:alt_shift_toggle";   # Layout switch options ("grp:alt_shift_toggle", "grp:win_space_toggle", "caps:escape")
  mouseSensitivity = -0.7;              # Range: -1.0 to 1.0 (0.0 = normal)
  accelProfile = "adaptive";            # "adaptive" (standard curve) or "flat" (no acceleration)
  naturalScroll = true;                 # Touchpad natural scrolling

  # Workspace & Window Management
  maxWorkspaces = 10;                   # Configurable maximum workspaces (default: 10)
  windowLayout = "dwindle";             # "dwindle" or "master"
  dwindleSplitDirection = 0;            # Window spawn direction: 0 = auto/follow mouse, 1 = left/top, 2 = right/bottom
  dwindleSmartSplit = false;            # true = split based on mouse pointer position within window
  dwindlePreserveSplit = true;          # true = preserve split layout on window close
  initialWorkspaceTracking = 1;         # 1 = spawn new apps on the workspace where they were launched

  # Minimalist Rice & Theme Options (Thin 1px borders, subtle 6px rounding)
  font = "JetBrainsMono Nerd Font";
  fontSize = 12;
  rounding = 6;
  borderSize = 1;
  gapsIn = 4;
  gapsOut = 8;
  gtkTheme = "adw-gtk3-dark";
  iconTheme = "Tela-circle-dark";
  cursorTheme = "Bibata-Modern-Classic";
  cursorSize = 24;
  qtScale = "1.25";                     # Global scale factor for Qt/KDE applications (1.0 = 100%, 1.25 = 125%, 1.5 = 150%)

  # Default / Fallback Color Palette (Dynamically overridden by Matugen on wallpaper change)
  colorBg = "#0c0e14";                  # Main background
  colorBgAlt = "#151821";               # Card / container background
  colorSurface = "#11131a";             # Input field / surface background
  colorBorder = "#222634";              # Inactive border
  colorBorderActive1 = "#89b4fa";       # Active border gradient start
  colorBorderActive2 = "#585b70";       # Active border gradient end
  colorFg = "#cdd6f4";                  # Foreground / main text
  colorFgMuted = "#7f849c";             # Muted / secondary text
  colorAccent = "#89b4fa";              # Primary accent
  colorAccentFg = "#0c0e14";            # Accent foreground

  # Muted Desaturated Syntax Accents
  colorRed = "#f38ba8";                 # Red (Errors, deletions)
  colorGreen = "#a6e3a1";               # Green (Success, additions)
  colorYellow = "#f9e2af";              # Yellow (Warnings)
  colorBlue = "#89b4fa";                # Blue (Directories, info)
  colorMagenta = "#cba6f7";             # Magenta (Keywords)
  colorCyan = "#94e2d5";                # Cyan (Paths, quotes)
  colorWarning = "#f38ba8";             # Warning / error color
}
