{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    numi
    raycast
    vlc-bin
  ];
}
