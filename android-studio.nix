{ config, pkgs, ... }:

{
  programs.adb.enable = true;

  # KVM necessário para o emulador Android rodar com aceleração de hardware
  boot.kernelModules = [ "kvm-intel" ];

  users.users.caya.extraGroups = [ "adbusers" "kvm" ];

  environment.systemPackages = with pkgs; [
    android-studio
    android-tools
  ];

  # Variáveis para melhorar desempenho do emulador Android
  environment.sessionVariables = {
    # Força uso de libs do sistema no emulador (melhora compatibilidade no NixOS)
    ANDROID_EMULATOR_USE_SYSTEM_LIBS = "1";
    # Usa Vulkan para renderização do emulador quando disponível
    ANDROID_EMU_VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/intel_icd.x86_64.json";
  };

  # Garante que o /dev/kvm seja acessível
  services.udev.extraRules = ''
    KERNEL=="kvm", GROUP="kvm", MODE="0660", TAG+="uaccess"
  '';
}
