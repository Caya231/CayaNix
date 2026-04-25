# Em configuration.nix ou num módulo separado (ex: steam.nix)

{ config, pkgs, ... }:

{
  # Habilita o Steam com suporte a hardware e Proton
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;      # Abre portas para Steam Remote Play
    dedicatedServer.openFirewall = false; # Muda para true se rodar servidores dedicados
    gamescopeSession.enable = false;     # Gamescope session standalone (opcional)
  };

  # Pacotes extras úteis para gaming
  environment.systemPackages = with pkgs; [
    steam
    steam-run          # Roda binários não-NixOS no FHS
    protonup-qt        # Gerenciador de versões do Proton-GE
    mangohud           # Overlay de FPS/GPU/CPU
    gamemode           # Otimizações de desempenho automáticas
    lutris             # Launcher alternativo (GOG, EGS, etc.)
    heroic             # Launcher para GOG e Epic Games
  ];

  # GameMode (desempenho sob demanda)
  programs.gamemode.enable = true;

  # Se usar GPU NVIDIA
  # hardware.nvidia.modesetting.enable = true;
}
