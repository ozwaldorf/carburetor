{
  name,
  variantNames,
  whiskersJson,
  ...
}:
{ pkgs, lib, ... }:
let
  palette = lib.importJSON whiskersJson;
in
pkgs."${name}".tools.mkWhiskersDerivation (
  {
    pname = "slk";
    src = ../../src/slk;
  }
  # The flake names macchiato warm and frappe cool, the reverse of their colors
  // lib.optionalAttrs (variantNames.macchiato == "warm" && variantNames.frappe == "cool") {
    whiskersColorOverrides = pkgs.writeText "whiskers.json" (
      builtins.toJSON (
        palette
        // {
          macchiato = palette.frappe;
          frappe = palette.macchiato;
        }
      )
    );
  }
)
