{ inputs, system, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # NOTE: Update to pear-desktop when updating repo version
    # pear-desktop 
    youtube-music
    # (inputs.pano-scrobbler.packages.${system}.default.overrideAttrs (old: {
    #   nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ pkgs.zstd ];
    # }))  
  ];
}
