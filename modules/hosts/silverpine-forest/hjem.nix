{ ... }:
{
  flake.nixosModules.silverpineHjem =
    { pkgs, ... }:
    {
      hjem.users.chompou = {
        packages = with pkgs; [
          emacs
          nixfmt
          vesktop
          wowup-cf
        ];
        directory = "/home/chompou";
      };
    };
}
