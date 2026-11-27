{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.nixporn;
  inherit (import ../../../lib/colors.nix { inherit lib; }) ghosttyTheme;
in
{
  config.nixporn.ghostty.theme = lib.mkIf (cfg.colorscheme == "nordic") {
    name = "nordic";
    source = pkgs.writeText "nordic-ghostty" (ghosttyTheme cfg.colorschemes.nordic.palette.ansi);
  };
}
