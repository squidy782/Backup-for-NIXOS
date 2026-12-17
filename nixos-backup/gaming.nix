{ pkgs, ... }:
{
  programs.steam = {
    enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];
    extraPackages = with pkgs; [
      libva-utils
      vulkan-loader
      vulkan-tools
      gamemode
    ];
  };

  programs.gamemode = {
    enable = true;
    settings.general.inhibit_screensaver = 1;
  };

  environment.sessionVariables = {
    VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/nvidia_icd.x86_64.json:/run/opengl-driver-32/share/vulkan/icd.d/nvidia_icd.i686.json";
  };
}
