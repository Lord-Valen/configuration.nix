{ den, ... }:
{
  den.aspects.heracles = {
    includes = with den.aspects; [
      development
      audio
      appimage
      gpg
      photography
      wallpaper

      pc
      xanmod
      btrfs
      bcachefs
      zsa
      drone

      sops

      networking
      kubo
      aria2

      stylix
      stylix-catppuccin-mocha

      sddm
      kde
      cosmic
      pipewire
      ollama
      podman

      fwupd

      japanese
      ratbag
      yubikey
      tablet

      flatpak

      localsend
      steam
      sunshine

      writing
      javascript
      nix-lang
      lisp
      rust
      android
      emacs-overlay
      printing
    ];

    nixos =
      { pkgs, ... }:
      {
        system.stateVersion = "24.05";
        stylix.targets.qt.enable = false;
        services.ollama.environmentVariables.OLLAMA_KV_CACHE_TYPE = "q8_0";
        programs.steam.extraPackages = with pkgs; [
          wineasio
          pkgsi686Linux.pipewire.jack
        ];
        environment.systemPackages = [ pkgs.mtkclient ];
      };

    to-users.homeManager.home.stateVersion = "24.05";

    provides.lord-valen = {
      includes = with den.aspects; [
        easyeffects
        musescore
        strawberry
        vscode
        emacs
        notes
        brave
        tor
        chat
        thunderbird
        zathura
        heroic
        lutris
        calibre
        vcv
        hermes-agent
        deluge
      ];
      homeManager = {
        stylix.targets.qt.enable = false;
      };
    };
  };
}
