{ config, pkgs, ... }:
{
  # Provide libstdc++ to the path so it can be found from virtual envs
  # https://discourse.nixos.org/t/importerror-libstdc-so-6-cannot-open-shared-object-file-no-such-file-or-directory/41988/4
  programs.bash.interactiveShellInit = ''
    export LD_LIBRARY_PATH="${pkgs.stdenv.cc.cc.lib}/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  '';
}
