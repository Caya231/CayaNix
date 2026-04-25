{ config, pkgs, ... }:

let
  unstable = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
    sha256 = "0cnf0mc3nvj08p0x3amjfp3gf51i3afkhwzh8rsx9pzmwpybayhh";
    }) { config = config.nixpkgs.config; };
in
{
  virtualisation.docker.enable = true;
  users.users.caya.extraGroups = [ "docker" ];

  environment.systemPackages = with pkgs; [
    unstable.winboat
    freerdp
  ];
}
