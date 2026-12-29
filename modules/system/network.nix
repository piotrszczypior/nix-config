{ config, pkgs, ... }:
{
  # Enable networking
  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [
      networkmanager-openconnect
    ];
  };

  # vpn
  networking.firewall.checkReversePath = false;
  environment.systemPackages = with pkgs; [
    wireguard-tools
    proton-vpn
    openconnect
    vpn-slice
  ];


  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;
}