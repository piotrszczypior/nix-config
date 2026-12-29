{ ... }:
{
    imports = [
        # system
        ../../modules/system/aliases.nix
        ../../modules/system/boot.nix
        ../../modules/system/locale.nix
        ../../modules/system/network.nix
        ../../modules/system/nvidia.nix
        ../../modules/system/packages.nix
        ../../modules/system/secureboot.nix
        ../../modules/system/services.nix
        ../../modules/system/users.nix
        ../../modules/system/virtualisation.nix

        # desktop
        ../../modules/desktop/i3wm.nix

        # programs
        ../../modules/programs/git.nix
        ../../modules/programs/nano.nix
        ../../modules/programs/npm.nix
        ../../modules/programs/python.nix
        ../../modules/programs/nemo.nix

        # vpn
        ../../modules/vpn/tuwien.nix
    ];
}
