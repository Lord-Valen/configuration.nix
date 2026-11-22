{ den, ... }:
{
  den.aspects.typst = {
    includes = with den.aspects; [ development ];
    elcoco = {
      source = ./typst.el;
      extraPackages =
        epkgs: with epkgs; [
          typst-ts-mode
          (treesit-grammars.with-grammars (g: [ g.tree-sitter-typst ]))
        ];
    };
  };

  den.aspects.writing = {
    provides.lord-valen.includes = with den.aspects; [ writing ];
    includes = with den.aspects; [ typst ];
    nixos = { pkgs, ... }: {
      fonts.packages = with pkgs; [
        (iosevka-bin.override { variant = "Aile"; })
        (iosevka-bin.override { variant = "Etoile"; })
        liberation_ttf
      ];
    };
    homeManager = { pkgs, ... }: {
      home.packages =
        with pkgs;
        [
          biber
          libreoffice
          typst
        ]
        ++ lib.optional (lib.versionAtLeast zotero.version "11.0.0") zotero;
    };
  };

  den.aspects.fonts.nixos = {
    fonts.fontDir.enable = true;
  };
}
