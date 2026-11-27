{ targetPath }:
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.nixporn;
  inherit (cfg) colorscheme;
  hasSpecific = builtins.pathExists (targetPath + "/${colorscheme}.nix");
  inherit (cfg.palette) ansi;
  themeName = cfg.colorschemes.${colorscheme}.slug;
  inherit (import ../../../lib/colors.nix { inherit lib; }) ghosttyTheme;
  theme = pkgs.writeText "${themeName}-ghostty" (ghosttyTheme ansi);
in
{
  config.nixporn.ghostty.theme = lib.mkIf (!hasSpecific) {
    name = themeName;
    source = theme;
  };
}
