{ config, pkgs, ... }:

{
  # Intel Arc B570 (Battlemage) usa o driver xe do kernel
  boot.kernelModules = [ "xe" ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver        # VA-API (iHD) para aceleração de vídeo
      intel-compute-runtime     # OpenCL via NEO
      level-zero                # API de compute de baixo nível (Vulkan compute)
      vulkan-loader
      vulkan-validation-layers
    ];
    extraPackages32 = with pkgs.pkgsi686Linux; [
      intel-media-driver
    ];
  };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
    VDPAU_DRIVER = "va_gl";
  };

  environment.systemPackages = with pkgs; [
    intel-gpu-tools    # intel_gpu_top para monitorar a GPU
    vulkan-tools       # vulkaninfo para diagnóstico
    libva-utils        # vainfo para verificar VA-API
  ];
}
