{ name, ... }:
{
  config,
  pkgs,
  lib,
  ...
}:
{
  options.${name}.themes.slk.enable = lib.mkEnableOption "installing ${name} themes to slk";
  config = lib.mkIf config.${name}.themes.slk.enable {
    xdg.configFile."slk/themes" = {
      source = pkgs.${name}.slk;
      recursive = true;
    };
  };
}
