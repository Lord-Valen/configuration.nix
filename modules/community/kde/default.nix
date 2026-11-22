{
  den.aspects.kde = {
    nixos = {
      xdg.portal.enable = true;

      services.libinput = {
        enable = true;
        touchpad.naturalScrolling = true;
      };

      services.desktopManager.plasma6.enable = true;
      programs.kdeconnect.enable = true;

      programs.ssh.enableAskPassword = true;
    };
    provides.to-users.homeManager = {
      # According to docs, this is inherited from the nixos config which infers the platform.
      # The docs lied.
      stylix.targets.qt.platform = "kde";
    };
  };
}
