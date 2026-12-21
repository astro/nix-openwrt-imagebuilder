# 25.12.7 imx/cortexa7
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa7/";
  sha256sums = {
    hash = "sha256-+ttKr3c0hcw2pLh4IX4nVEMVsamUqS7SpeDIVCKivXg=";
    name = "imx_cortexa7-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa7/sha256sums";
  };
  imagebuilder = {
    sha256 = "39bcc0389c26eb439a096b7b3af94e7eb4f9ebb1bd87d4f34854830a3b7fd30d";
    filename = "openwrt-imagebuilder-25.12.7-imx-cortexa7.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-EsdvKiu5PVndUmoBJtSELb/q8DvBYqVyCmRYgSetm44=";
    name = "imx_cortexa7-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa7/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "485d131b31540b347fb3ddcce7e3156f";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "blkid"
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
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-485d131b31540b347fb3ddcce7e3156f";
    profiles = {
      technexion_imx7d-pico-pi = {
        device_packages = [
          "kmod-sound-core"
          "kmod-sound-soc-imx"
          "kmod-sound-soc-imx-sgtl5000"
          "kmod-can"
          "kmod-can-flexcan"
          "kmod-can-raw"
          "kmod-leds-gpio"
          "kmod-input-touchscreen-edt-ft5x06"
          "kmod-usb-hid"
          "kmod-btsdio"
          "kmod-brcmfmac"
          "brcmfmac-firmware-4339-sdio"
          "cypress-nvram-4339-sdio"
        ];
      };
    };
  };
  kmods."6.12.122-1-485d131b31540b347fb3ddcce7e3156f" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa7/kmods/6.12.122-1-485d131b31540b347fb3ddcce7e3156f/";
    sourceInfo = {
      hash = "sha256-VPOY05z9HXSL0vzp28tQ2kg7Dm4Rzd3qUJZ9EZUfRGk=";
      name = "kmods-imx_cortexa7-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa7/kmods/6.12.122-1-485d131b31540b347fb3ddcce7e3156f/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa7/packages/";
    sourceInfo = {
      hash = "sha256-QzkMllrop7dljZ5WLG+Fh2OMVOnIq1GcYvCZ1zzhiw0=";
      name = "imx_cortexa7-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa7/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a7_neon-vfpv4";
  feeds = import ./../../../packages/arm_cortex-a7_neon-vfpv4.nix;
}
