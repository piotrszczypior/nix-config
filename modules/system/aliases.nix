{ config, ... }:
{
  # Shared shell aliases; the flake target follows the host's name
  # (desktop / laptop), so the same alias works on every machine.
  environment.shellAliases = {
    nixrebuild = "sudo nixos-rebuild switch --flake ~/nix-config#${config.networking.hostName}";
    nixcode = "code ~/nix-config";
  };
}
