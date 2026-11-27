{ config, lib, ... }:
let
  cfg = config.nixporn;
  inherit (cfg.ghostty) theme;
in
{
  imports = lib.nixporn.scanPaths ./.;

  # Select the file independently of which clients install it.
  options.nixporn.ghostty.theme = lib.mkOption {
    internal = true;
    type = lib.types.submodule {
      options = {
        name = lib.mkOption { type = lib.types.str; };
        source = lib.mkOption { type = lib.types.path; };
      };
    };
  };

  config = lib.mkIf (cfg.enable && cfg.ghostty.enable) {
    xdg.configFile."ghostty/themes/${theme.name}".source = theme.source;
    programs.ghostty.settings.theme = "light:${theme.name},dark:${theme.name}";
  };
}
