# 25.12.7 mxs/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mxs/generic/";
  sha256sums = {
    hash = "sha256-iYvwbz6Fs37UoCQDnWmFPgm8oAfa9ig2FAD69TK2D8E=";
    name = "mxs_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mxs/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "226721fe4ddcbf7d92d18334c7014d5258554a4c26e1791205f7fb790cd26635";
    filename = "openwrt-imagebuilder-25.12.7-mxs-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-6NwOCzgGInWR87KpheKG5DpbEsY5iEmB/qG2xXCIxJk=";
    name = "mxs_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mxs/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_arm926ej-s";
    linux_kernel = {
      release = "1";
      vermagic = "e3db872fe53512576da0aac1fb0544bb";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "firewall4"
      "fstools"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-e3db872fe53512576da0aac1fb0544bb";
    profiles = {
      i2se_duckbill = {
        device_packages = [
          "-dnsmasq"
          "-firewall4"
          "-mtd"
          "-nftables"
          "-odhcpd-ipv6only"
          "-ppp"
          "-kmod-nft-offload"
          "uboot-envtools"
          "kmod-leds-gpio"
        ];
      };
      olinuxino_maxi = {
        device_packages = [
          "kmod-usb-net-smsc95xx"
          "kmod-pinctrl-mcp23s08-i2c"
          "kmod-pinctrl-mcp23s08-spi"
          "kmod-leds-gpio"
          "kmod-sound-core"
        ];
      };
      olinuxino_micro = {
        device_packages = [
          "kmod-pinctrl-mcp23s08-spi"
          "kmod-pinctrl-mcp23s08-i2c"
          "kmod-leds-gpio"
        ];
      };
    };
  };
  kmods."6.12.122-1-e3db872fe53512576da0aac1fb0544bb" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mxs/generic/kmods/6.12.122-1-e3db872fe53512576da0aac1fb0544bb/";
    sourceInfo = {
      hash = "sha256-RS5SuSVr6ebhrvE4skMncsgB7aGPTGwWNnjq2Rg9P9A=";
      name = "kmods-mxs_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mxs/generic/kmods/6.12.122-1-e3db872fe53512576da0aac1fb0544bb/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mxs/generic/packages/";
    sourceInfo = {
      hash = "sha256-bWrhTO21cFKDSz01dMMl7ee4+SZWedom888bkyuGXY4=";
      name = "mxs_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mxs/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_arm926ej-s";
  feeds = import ./../../../packages/arm_arm926ej-s.nix;
}
