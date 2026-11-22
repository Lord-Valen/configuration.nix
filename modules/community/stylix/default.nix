{ inputs, ... }:
{
  den.aspects.stylix = {
    os =
      { lib, pkgs, ... }:
      {
        imports = [ inputs.stylix.nixosModules.stylix ];
        stylix = {
          enable = true;
          base16Scheme = lib.mkDefault "${pkgs.base16-schemes}/share/themes/nord.yaml";
          targets = {
            # This breaks the console otherwise
            console.enable = false;
          };
          overlays.enable = false;
        };
      };
    homeManager = {
      imports = [ inputs.stylix.homeModules.stylix ];
      stylix.enable = true;
      nixos.stylix.homeManagerIntegration.autoImport = false;
    };
    provides.root.homeManager.stylix.enable = false;
  };
}
