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
  config.nixporn.ghostty.theme = lib.mkIf (cfg.colorscheme == "gruvbox") {
    name = "gruvbox";
    source = pkgs.writeText "gruvbox-ghostty" (ghosttyTheme cfg.colorschemes.gruvbox.palette.ansi);
  };
}
