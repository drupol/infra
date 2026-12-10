{ den, inputs, ... }:
{
  flake-file.inputs = {
    nixpkgs-master.url = "github:NixOS/nixpkgs/master";
  };

  den.aspects.base = {
    homeManager =
      { config, pkgs, ... }:
      {
        nixpkgs = {
          overlays = [
            (final: _prev: {
              master = import inputs.nixpkgs-master {
                inherit (final) config system;
              };
            })
          ];
        };

        programs = {
          gpg = {
            enable = true;
            package = pkgs.master.gnupg_25_experimental;

            settings = {
              default-key = den.aspects.${config.home.username}.meta.key;
            };
          };
        };

        services = {
          gpg-agent = {
            enable = true;
            enableSshSupport = true;
            pinentry.package = pkgs.pinentry-curses;
            sshKeys = den.aspects.${config.home.username}.meta.keygrip;
          };
        };
      };
  };
}
