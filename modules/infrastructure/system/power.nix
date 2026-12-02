{
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [ acpi ];
      services.upower.enable = true;
    };

  flake.modules.nixos.mobile = {
    # Asahi kernel handles power management via ARM_APPLE_SOC_CPUFREQ.
    # schedutil is the recommended governor for Apple Silicon.
    powerManagement = {
      enable = true;
      cpuFreqGovernor = "schedutil";
    };
  };
}
