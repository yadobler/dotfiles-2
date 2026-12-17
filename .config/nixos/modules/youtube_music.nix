{ inputs, system, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ytmdesktop
    (inputs.pano-scrobbler.packages.${system}.default.overrideAttrs (old: {
      nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ pkgs.zstd ];
    }))  
  ];
}
