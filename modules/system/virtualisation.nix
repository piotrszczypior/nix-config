{ config, pkgs, ... }:
{
  virtualisation.docker = {
    enable = true;
  };

  # users.users.piotrszczypior.extraGroups = [ "docker" ];

  virtualisation.virtualbox.host.enable = false;
  virtualisation.virtualbox.host.enableExtensionPack = false;
  users.extraGroups.vboxusers.members = [ "piotrszczypior" ];
  boot.kernelParams = [ "kvm.enable_virt_at_load=0" ];

  services.xserver.displayManager.setupCommands = ''
    ${pkgs.xhost}/bin/xhost +local:docker
  '';
}