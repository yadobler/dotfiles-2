{ inputs, system, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ytmdesktop
    inputs.pano-scrobbler.packages.${system}.default
  ];
}
