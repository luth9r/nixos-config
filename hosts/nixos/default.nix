{ pkgs, inputs, vars, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../common
  ];

  networking.hostName = vars.hostname;

  # Dual-boot / hardware clock in local time
  time.hardwareClockInLocalTime = true;

  # Host-specific & Antigravity system packages
  environment.systemPackages = with pkgs; [
    micro
    inputs.antigravity-nix.packages.x86_64-linux.default
    inputs.antigravity-nix.packages.x86_64-linux.google-antigravity-ide
    inputs.antigravity-nix.packages.x86_64-linux.google-antigravity-cli
  ];
}
