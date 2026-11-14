{ inputs, ... }:
{
  flake.nixosModules.panoScrobbler =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        inputs.pano-scrobbler.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
}
