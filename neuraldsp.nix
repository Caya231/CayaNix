{ config, pkgs, ... }:

{
  # Pipewire acts as both PulseAudio AND JACK server simultaneously,
  # so you never need to kill one to use the other.
  services.pipewire.jack.enable = true;

  environment.systemPackages = with pkgs; [
    qjackctl    # GUI to monitor/configure JACK (works fine with Pipewire-JACK)
    wineasio    # redirects Wine ASIO calls to JACK/Pipewire
    yabridge    # modern VST2/VST3 bridge: run Windows plugins in Linux DAWs
    yabridgectl # CLI manager for yabridge
  ];

  # -----------------------------------------------------------------------
  # FIRST-TIME SETUP (run these once after nixos-rebuild switch)
  # -----------------------------------------------------------------------
  #
  # 1. Register wineasio inside your Wine prefix:
  #
  #   WINEARCH=win64 wine64 regsvr32 \
  #     $(nix-build '<nixpkgs>' -A wineasio --no-out-link)/lib/wine/x86_64-windows/wineasio.dll
  #
  # 2. Install Wine runtime dependencies:
  #
  #   WINEARCH=win64 winetricks d3dx9 d9vk dotnet35 dotnet452 \
  #     dxvk gdiplusvcrun2019 corefonts tahoma
  #
  # 3. Set Wine to Windows 10 mode:
  #
  #   WINEARCH=win64 winecfg
  #   → Applications tab → Windows 10 → Apply → OK
  #
  # 4. Install iLok License Manager, activate your licences, then install
  #    the NeuralDSP installer:
  #
  #   WINEARCH=win64 wine ~/Downloads/<iLok-installer>.exe
  #   WINEARCH=win64 wine ~/.wine/drive_c/Program\ Files\ \(x86\)/iLok\ License\ Manager/iLok\ License\ Manager.exe
  #   WINEARCH=win64 wine ~/Downloads/<NeuralDSP-installer>.exe
  #
  # 5. Launch the plugin (example):
  #
  #   WINEARCH=win64 wine ~/.wine/drive_c/Program\ Files/Neural\ DSP/<Plugin>/<Plugin>.exe
  #   → select WineASIO as the audio service
  #
  # -----------------------------------------------------------------------
  # OPTIONAL: use yabridge to load the plugin inside Reaper (or any Linux DAW)
  # without opening a separate Wine window:
  #
  #   yabridgectl add ~/.wine/drive_c/Program\ Files/Neural\ DSP/<Plugin>
  #   yabridgectl sync
  #   Then scan for VST plugins in Reaper.
  # -----------------------------------------------------------------------
}
