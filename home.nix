
{ pkgs, ... }:

{
  imports = [
  ./modules/home/kitty.nix
  ./modules/home/fastfetch.nix
  ./modules/home/pointer.nix
  ./modules/home/yazi.nix
  ./modules/home/mimeapps.nix
  ./modules/home/starship.nix
  ./modules/home/clock-rs.nix
  ];

  home.stateVersion = "26.05";

  home.packages = with pkgs; [
  ];
  programs.bash.enableCompletion = true;
}
