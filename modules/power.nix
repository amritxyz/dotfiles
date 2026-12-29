# from .local/share/99-power.conf
{ ... }:
{
  services.thermald.enable = true;
  services.tlp.enable = true;
  services.tlp.settings = {
    TLP_AUTO_SWITCH = 1;
    TLP_PROFILE_AC = "PRF";
    TLP_PROFILE_BAT = "BAL";

    # CPU
    CPU_SCALING_GOVERNOR_ON_PRF = "performance";
    CPU_SCALING_GOVERNOR_ON_BAL = "powersave";
    CPU_SCALING_GOVERNOR_ON_SAV = "powersave";

    CPU_ENERGY_PERF_POLICY_ON_PRF = "performance";
    CPU_ENERGY_PERF_POLICY_ON_BAL = "balance_power";
    CPU_ENERGY_PERF_POLICY_ON_SAV = "power";

    CPU_MIN_PERF_ON_PRF = 0;
    CPU_MAX_PERF_ON_PRF = 100;
    CPU_MAX_PERF_ON_BAL = 100;
    CPU_MAX_PERF_ON_SAV = 60;

    CPU_BOOST_ON_PRF = 1;
    CPU_BOOST_ON_BAL = 1;
    CPU_BOOST_ON_SAV = 0;

    CPU_HWP_DYN_BOOST_ON_PRF = 1;
    CPU_HWP_DYN_BOOST_ON_BAL = 1;
    CPU_HWP_DYN_BOOST_ON_SAV = 0;

    PLATFORM_PROFILE_ON_PRF = "performance";
    PLATFORM_PROFILE_ON_BAL = "balanced";
    PLATFORM_PROFILE_ON_SAV = "low-power";

    # Intel GPU
    INTEL_GPU_MIN_FREQ_ON_PRF = 300;
    INTEL_GPU_MAX_FREQ_ON_PRF = 1400;
    INTEL_GPU_BOOST_FREQ_ON_PRF = 1400;
    INTEL_GPU_MIN_FREQ_ON_BAL = 300;
    INTEL_GPU_MAX_FREQ_ON_BAL = 1400;
    INTEL_GPU_BOOST_FREQ_ON_BAL = 1400;

    # Wi-Fi power saving off everywhere
    WIFI_PWR_ON_PRF = "off";
    WIFI_PWR_ON_BAL = "off";
    WIFI_PWR_ON_SAV = "off";

    # PCIe
    RUNTIME_PM_ON_PRF = "on";
    RUNTIME_PM_ON_BAL = "auto";
    RUNTIME_PM_ON_SAV = "auto";
    PCIE_ASPM_ON_PRF = "performance";
    PCIE_ASPM_ON_BAL = "powersave";
    PCIE_ASPM_ON_SAV = "powersupersave";

    # USB
    USB_AUTOSUSPEND = 1;
    USB_EXCLUDE_PRINTER = 0;

    # Battery care
    START_CHARGE_THRESH_BAT0 = 0;
    STOP_CHARGE_THRESH_BAT0 = 1;
    # START_CHARGE_THRESH_BAT0 = 80;
    # STOP_CHARGE_THRESH_BAT0 = 1;
  };
}
