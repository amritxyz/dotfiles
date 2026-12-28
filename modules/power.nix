# from .local/share/99-power.conf
{ ... }:
{
  services.thermald.enable = true;
  services.tlp.enable = true;
  services.tlp.settings = {
    CPU_SCALING_GOVERNOR_ON_AC = "performance";
    CPU_SCALING_GOVERNOR_ON_BAT = "powersave"; # unset would keep "performance" after unplugging
    CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
    CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";
    PLATFORM_PROFILE_ON_AC = "performance";
    PLATFORM_PROFILE_ON_BAT = "balanced";
    CPU_BOOST_ON_AC = 1;
    CPU_BOOST_ON_BAT = 1;
    CPU_BOOST_ON_SAV = 0;
    CPU_HWP_DYN_BOOST_ON_AC = 1;
    CPU_HWP_DYN_BOOST_ON_BAT = 1;
    CPU_HWP_DYN_BOOST_ON_SAV = 0;
    INTEL_GPU_MIN_FREQ_ON_AC = 300;
    INTEL_GPU_MIN_FREQ_ON_BAT = 300;
    INTEL_GPU_MAX_FREQ_ON_AC = 1400;
    INTEL_GPU_MAX_FREQ_ON_BAT = 1400;
    INTEL_GPU_BOOST_FREQ_ON_AC = 1400;
    INTEL_GPU_BOOST_FREQ_ON_BAT = 1400;
    WIFI_PWR_ON_AC = "off";
    WIFI_PWR_ON_BAT = "off";
    START_CHARGE_THRESH_BAT0 = 80;
    STOP_CHARGE_THRESH_BAT0 = 1;
    USB_AUTOSUSPEND = 1;
    USB_EXCLUDE_PRINTER = 0;
    RUNTIME_PM_ON_AC = "on";
    RUNTIME_PM_ON_BAT = "auto";
    PCIE_ASPM_ON_AC = "performance";
    PCIE_ASPM_ON_BAT = "powersave";
  };
}
