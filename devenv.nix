{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

{
  packages = [ pkgs.git ];

  languages = {
    javascript = {
      enable = true;
      npm = {
        enable = true;
        install.enable = false; # no `npm i` at devenv shell enter
      };
    };
    typescript.enable = true;
  };

  # See full reference at https://devenv.sh/reference/options/
}
