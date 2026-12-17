{ lib, osConfig, ... }:
{
  home.stateVersion = lib.mkDefault osConfig.system.stateVersion;
  programs.home-manager.enable = true;
  programs.bash.enable = true;

}
