{
  den,
  ...
}:
{
  den.aspects.base = {
    homeManager =
      { config, pkgs, ... }:
      {
        programs = {
          password-store = {
            enable = true;
            package = pkgs.gopass.override { gnupg = config.programs.gpg.package; };

            settings = {
              PASSWORD_STORE_DIR = "${config.xdg.configHome}/.password-store";
              PASSWORD_STORE_KEY = den.aspects.${config.home.username}.meta.key;
            };
          };
        };
      };
  };
}
