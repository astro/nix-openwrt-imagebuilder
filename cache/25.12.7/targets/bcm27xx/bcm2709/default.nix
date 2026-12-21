# 25.12.7 bcm27xx/bcm2709
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2709/";
  sha256sums = {
    hash = "sha256-U4TJKswIQSy/bzfDD+h9g2p9etgX+/V0pRQ6hGjzFCM=";
    name = "bcm27xx_bcm2709-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2709/sha256sums";
  };
  imagebuilder = {
    sha256 = "35ee42889f04a129ef499a3aa907085140632890bf9790527e4f19246fc16129";
    filename = "openwrt-imagebuilder-25.12.7-bcm27xx-bcm2709.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-RK7bImZ40W1en1DGFDyj65Uon+fcg0Qb3HcNh9tkWmo=";
    name = "bcm27xx_bcm2709-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2709/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "4cfc702b2363dff1e9d322bd9093d4b8";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "bcm27xx-gpu-fw"
      "bcm27xx-utils"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "e2fsprogs"
      "firewall4"
      "fstools"
      "kmod-fs-vfat"
      "kmod-nft-offload"
      "kmod-nls-cp437"
      "kmod-nls-iso8859-1"
      "kmod-sound-arm-bcm2835"
      "kmod-sound-core"
      "kmod-usb-hid"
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
    ];
    kmods_target = "6.12.122-1-4cfc702b2363dff1e9d322bd9093d4b8";
    profiles = {
      rpi-2 = {
        device_packages = [
          "cypress-firmware-43430-sdio"
          "brcmfmac-nvram-43430-sdio"
          "cypress-firmware-43455-sdio"
          "brcmfmac-nvram-43455-sdio"
          "kmod-brcmfmac"
          "wpad-basic-mbedtls"
          "kmod-i2c-bcm2835"
          "kmod-spi-bcm2835"
          "kmod-spi-bcm2835-aux"
        ];
      };
    };
  };
  kmods."6.12.122-1-4cfc702b2363dff1e9d322bd9093d4b8" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2709/kmods/6.12.122-1-4cfc702b2363dff1e9d322bd9093d4b8/";
    sourceInfo = {
      hash = "sha256-FZzNS763Ikf8v9mpxgZPRLQVtK/9FFc4V3JZ4+FXy7A=";
      name = "kmods-bcm27xx_bcm2709-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2709/kmods/6.12.122-1-4cfc702b2363dff1e9d322bd9093d4b8/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2709/packages/";
    sourceInfo = {
      hash = "sha256-1E8Ej8dkp4nIpIq6+OzCFSrqV3SsrdqK6zWrbpSkXWI=";
      name = "bcm27xx_bcm2709-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2709/packages/packages.adb";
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
