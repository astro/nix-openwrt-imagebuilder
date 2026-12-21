# 25.12.7 siflower/sf21
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/siflower/sf21/";
  sha256sums = {
    hash = "sha256-jLudtCbnnxzQqD0yGETUf2Lx+o5S0V7LNAhoFBWfsSo=";
    name = "siflower_sf21-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/siflower/sf21/sha256sums";
  };
  imagebuilder = {
    sha256 = "6ea4fc2b51fb62f7ffde733da41eaaa7f25a69c0efa26efe853362739605fdbe";
    filename = "openwrt-imagebuilder-25.12.7-siflower-sf21.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-PuCltdtH7kngv8Lv3FYc/I8SlR4ef7K5ionUTNVYbiA=";
    name = "siflower_sf21-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/siflower/sf21/profiles.json";
  };
  profiles.extract = {
    arch_packages = "riscv64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "795a22442727cd09fecc304427983053";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "firewall4"
      "fitblk"
      "fstools"
      "kmod-gpio-button-hotplug"
      "kmod-nft-offload"
      "libc"
      "libgcc"
      "libustream-mbedtls"
      "logd"
      "mtd"
      "netifd"
      "nftables"
      "odhcp6c"
      "odhcpd-ipv6only"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-795a22442727cd09fecc304427983053";
    profiles = {
      bananapi_bpi-rv2-nand = {
        device_packages = [
          "kmod-usb-dwc2"
          "kmod-phy-sf21-usb"
          "kmod-phy-airoha-en8811h"
          "kmod-rtc-pcf8563"
          "kmod-i2c-designware-platform"
        ];
      };
      bananapi_bpi-rv2-nor = {
        device_packages = [
          "kmod-usb-dwc2"
          "kmod-phy-sf21-usb"
          "kmod-phy-airoha-en8811h"
          "kmod-rtc-pcf8563"
          "kmod-i2c-designware-platform"
        ];
      };
    };
  };
  kmods."6.12.122-1-795a22442727cd09fecc304427983053" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/siflower/sf21/kmods/6.12.122-1-795a22442727cd09fecc304427983053/";
    sourceInfo = {
      hash = "sha256-WXWz9JkJ5LjfulQmfWdunTKAfKAnLloGOabHa2dV4ME=";
      name = "kmods-siflower_sf21-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/siflower/sf21/kmods/6.12.122-1-795a22442727cd09fecc304427983053/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/siflower/sf21/packages/";
    sourceInfo = {
      hash = "sha256-TaK9cyhRJZegrtW6B+FsLea1xPrMilZyOLGHailkz0s=";
      name = "siflower_sf21-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/siflower/sf21/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "riscv64_generic";
  feeds = import ./../../../packages/riscv64_generic.nix;
}
