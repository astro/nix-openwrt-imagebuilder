# snapshot exynos/cortexa9
{
  baseUrl = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/";
  sha256sums = {
    hash = "sha256-fAsPwq2bvlndqDe+o63HmdCIuzLK9Z3DlDtMS0SkcM0=";
    name = "exynos_cortexa9-sha256sums";
    url = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/sha256sums";
  };
  imagebuilder = {
    sha256 = "8b4bb894f2a501b509f9662ff2a65e49b234edadd10b307a6817b621b482fc45";
    filename = "openwrt-imagebuilder-exynos-cortexa9.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-LPjy3jwDWbrqWBG4d+0emDDmd3j3lwy4AHLpPqwLQKY=";
    name = "exynos_cortexa9-profiles.json";
    url = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a9_neon";
    linux_kernel = {
      release = "1";
      vermagic = "b15b68dbf11849599ba4f79f8490cc2e";
      version = "6.18.68";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "e2fsprogs"
      "firewall4"
      "fstools"
      "kmod-nft-offload"
      "libc"
      "libgcc"
      "libustream-mbedtls"
      "logd"
      "mkf2fs"
      "mtd"
      "netifd"
      "nftables"
      "odhcp6c"
      "odhcpd-ipv6only"
      "partx-utils"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
      "ustp"
    ];
    kmods_target = "6.18.68-1-b15b68dbf11849599ba4f79f8490cc2e";
    profiles = {
      hardkernel_odroid-u2 = {
        device_packages = [
          "kmod-hwmon-pwmfan"
          "kmod-usb-storage"
        ];
      };
      hardkernel_odroid-u3 = {
        device_packages = [
          "kmod-hwmon-pwmfan"
          "kmod-usb-storage"
          "kmod-gpio-button-hotplug"
        ];
      };
      hardkernel_odroid-x2 = {
        device_packages = [
          "kmod-hwmon-pwmfan"
          "kmod-usb-storage"
          "kmod-gpio-button-hotplug"
        ];
      };
    };
  };
  kmods."6.18.68-1-b15b68dbf11849599ba4f79f8490cc2e" = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/kmods/6.18.68-1-b15b68dbf11849599ba4f79f8490cc2e/";
    sourceInfo = {
      hash = "sha256-N50jZ14xb2M1p29xPEdU91NmhTMA5ataj5liKHJxv1c=";
      name = "kmods-exynos_cortexa9-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/kmods/6.18.68-1-b15b68dbf11849599ba4f79f8490cc2e/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/packages/";
    sourceInfo = {
      hash = "sha256-YemfJekXlhhgyMia2yHlTSKhC0VJyx5kgMozgGgy6k0=";
      name = "exynos_cortexa9-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a9_neon";
  feeds = import ./../../../packages/arm_cortex-a9_neon.nix;
}
