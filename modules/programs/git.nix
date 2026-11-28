{ config, pkgs, ... }:
{
  environment.variables = {
    EDITOR = "nano"; 
    VISUAL = "nano";
  };

  programs.git = {
    enable = true;

    config = {
      alias = {
        st = "status";
        pf = "push --force-with-lease";
      };
    };
  };
}
