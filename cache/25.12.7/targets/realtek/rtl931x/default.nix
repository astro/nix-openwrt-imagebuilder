# 25.12.7 realtek/rtl931x
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x/";
  sha256sums = {
    hash = "sha256-PF9Ik/UembdnIv07R/VkWHDJh65gkSrpIdiroZpx8eQ=";
    name = "realtek_rtl931x-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x/sha256sums";
  };
  imagebuilder = {
    sha256 = "576569d3fefeca76169949550ddaf804ffd1530aba8f1ac17f0183169c7f1bf5";
    filename = "openwrt-imagebuilder-25.12.7-realtek-rtl931x.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-6AOcbQV+2z03yaHhQpzOpZzYHihjGkwhr3pCmxlOnpA=";
    name = "realtek_rtl931x-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_24kc";
    linux_kernel = {
      release = "1";
      vermagic = "90c8ceac03432934f77e4313bb378f5c";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dropbear"
      "ethtool"
      "firewall4"
      "fstools"
      "kmod-gpio-button-hotplug"
      "libc"
      "libgcc"
      "libustream-mbedtls"
      "logd"
      "mtd"
      "netifd"
      "odhcp6c"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-90c8ceac03432934f77e4313bb378f5c";
    profiles = {
      plasmacloud_esx28 = {
        device_packages = [ "kmod-hwmon-adt7475" ];
      };
      plasmacloud_psx28 = {
        device_packages = [
          "kmod-hwmon-adt7475"
          "poemgr"
        ];
      };
    };
  };
  kmods."6.12.122-1-90c8ceac03432934f77e4313bb378f5c" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x/kmods/6.12.122-1-90c8ceac03432934f77e4313bb378f5c/";
    sourceInfo = {
      hash = "sha256-6Tsz0zHFmkrP3QtjcbVCQ5adOszxGUKNU+35w4eUEjc=";
      name = "kmods-realtek_rtl931x-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x/kmods/6.12.122-1-90c8ceac03432934f77e4313bb378f5c/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x/packages/";
    sourceInfo = {
      hash = "sha256-Y0EH+K5tbiMrSEHGyXkydDRObnoZyk7+YyB2NmziaG4=";
      name = "realtek_rtl931x-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mips_24kc";
  feeds = import ./../../../packages/mips_24kc.nix;
}
