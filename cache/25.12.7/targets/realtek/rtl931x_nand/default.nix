# 25.12.7 realtek/rtl931x_nand
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x_nand/";
  sha256sums = {
    hash = "sha256-FjHp1A4DYbXVHgMeJqOWqr7V6QHnlekZpjrqJ1GAQ+o=";
    name = "realtek_rtl931x_nand-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x_nand/sha256sums";
  };
  imagebuilder = {
    sha256 = "9fd5e5b097534f9d1fd360c0c876adfe13f14b14cb86593dc62420ae886c1d75";
    filename = "openwrt-imagebuilder-25.12.7-realtek-rtl931x_nand.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-Y3o+EOdfo5BRxz4UaG/PvoGm7N5eP5IttbRe65vtXDY=";
    name = "realtek_rtl931x_nand-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x_nand/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_24kc";
    linux_kernel = {
      release = "1";
      vermagic = "52e8e08f6a3ac7b6f6d74f9e533a9ba3";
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
    kmods_target = "6.12.122-1-52e8e08f6a3ac7b6f6d74f9e533a9ba3";
    profiles = {
      linksys_lgs352c = {
        device_packages = [ "kmod-hwmon-lm63" ];
      };
    };
  };
  kmods."6.12.122-1-52e8e08f6a3ac7b6f6d74f9e533a9ba3" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x_nand/kmods/6.12.122-1-52e8e08f6a3ac7b6f6d74f9e533a9ba3/";
    sourceInfo = {
      hash = "sha256-P3Gm8UBzdysepsMZFCxT+Q1gUqlQFI/e7NAmQjvr7r4=";
      name = "kmods-realtek_rtl931x_nand-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x_nand/kmods/6.12.122-1-52e8e08f6a3ac7b6f6d74f9e533a9ba3/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x_nand/packages/";
    sourceInfo = {
      hash = "sha256-wQodmkLEECe0mSK/IhsiP1qt0YFDDxm6PEWO8ag4hgw=";
      name = "realtek_rtl931x_nand-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl931x_nand/packages/packages.adb";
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
