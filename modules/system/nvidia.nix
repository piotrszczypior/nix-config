{ config, pkgs, ... }:
{
  nixpkgs.config = {
    allowUnfree = true;
    cudaSupport = true;
    cudaCapabilities = [ "8.9" ];

    packageOverrides = super: {
      _cuda = super._cuda.extend (
        _: prevAttrs: {
          extensions = prevAttrs.extensions ++ [ (_: _: { cuda_compat = null; }) ];
        }
      );
    };
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.graphics.enable = true;

  hardware.nvidia-container-toolkit.enable = true;  
  
  environment.systemPackages = with pkgs; [
    cudaPackages.cuda_nvcc
    cudaPackages.cuda_cudart
  ];

  # CUDA for Python virtual envs (torch etc.). libcuda.so comes from the driver
  # that matches the running kernel module, exposed under /run/opengl-driver/lib
  # (hardware.graphics.enable) - do not point at a store path of nvidia_x11,
  # it may be a different version than the loaded driver.
  programs.bash.interactiveShellInit = ''
    export LD_LIBRARY_PATH="/run/opengl-driver/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
    export CUDA_PATH="${pkgs.cudaPackages.cudatoolkit}"
  '';

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
}