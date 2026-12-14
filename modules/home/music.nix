{inputs, ...}: {
  imports = [inputs.sonora.homeModules.default];

  programs.sonora = {
    enable = true;
    settings = {
      general.provider = "subsonic";
      playback.gapless = true;
    };
  };
}
