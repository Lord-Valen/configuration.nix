{
  den.aspects.sunshine = {
    os = { pkgs, ... }: {
      services.sunshine = {
        enable = true;
        autoStart = false;
        openFirewall = true;
      };
      environment.systemPackages = with pkgs; [
        kdePackages.krfb
      ];
    };
  };
}
