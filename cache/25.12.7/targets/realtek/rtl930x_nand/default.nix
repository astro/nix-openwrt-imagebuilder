# 25.12.7 realtek/rtl930x_nand
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl930x_nand/";
  sha256sums = {
    hash = "sha256-LUVk3bFvm38Z8AjmYzePBZq9IegNHqh0V5xnER7dCsM=";
    name = "realtek_rtl930x_nand-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl930x_nand/sha256sums";
  };
  imagebuilder = {
    sha256 = "c404dd7bd314b77de24ab6bb5ed8e19b276ea62644e916b61e747833e5d2c25c";
    filename = "openwrt-imagebuilder-25.12.7-realtek-rtl930x_nand.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-3BnMZSsSG3yJMVsXi6AwikFNi3C8epeG4WArqE/c0gs=";
    name = "realtek_rtl930x_nand-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl930x_nand/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_24kc";
    linux_kernel = {
      release = "1";
      vermagic = "73031c6debcb8284323036b51e247f9b";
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
    kmods_target = "6.12.122-1-73031c6debcb8284323036b51e247f9b";
    profiles = {
      linksys_lgs328c = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-73031c6debcb8284323036b51e247f9b" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl930x_nand/kmods/6.12.122-1-73031c6debcb8284323036b51e247f9b/";
    sourceInfo = {
      hash = "sha256-HzpuMrX3G1ph351lfcnUWVvvvbCtTqxognjZ5lRgXxs=";
      name = "kmods-realtek_rtl930x_nand-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl930x_nand/kmods/6.12.122-1-73031c6debcb8284323036b51e247f9b/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl930x_nand/packages/";
    sourceInfo = {
      hash = "sha256-0gsN6+A/TBXxN9fzhcH2ZQI1st2l1eQ9y5NQ3XOoYsc=";
      name = "realtek_rtl930x_nand-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl930x_nand/packages/packages.adb";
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
