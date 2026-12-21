# 25.12.7 armsr/armv7
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv7/";
  sha256sums = {
    hash = "sha256-b8qAkT/a5Esf7UdTav/Qx1vNwEs2c7my24A2DG6j1no=";
    name = "armsr_armv7-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv7/sha256sums";
  };
  imagebuilder = {
    sha256 = "91397b77a91bc4bce21fde18356319a0acb773955c87489ad03d36f8c36bf55c";
    filename = "openwrt-imagebuilder-25.12.7-armsr-armv7.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-U09ZOaUV55Pk8HYpIFFOpO/6lKxpiSMTViad2VoN1ls=";
    name = "armsr_armv7-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv7/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a15_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "8646580d821d9cb3d509e8c62ee897a4";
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
      "kmod-fs-vfat"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-8646580d821d9cb3d509e8c62ee897a4";
    profiles = {
      generic = {
        device_packages = [
          "kmod-amazon-ena"
          "kmod-e1000e"
          "kmod-vmxnet3"
          "kmod-rtc-rx8025"
          "kmod-i2c-mux-pca954x"
          "kmod-gpio-pca953x"
          "partx-utils"
          "kmod-wdt-sp805"
          "kmod-mvneta"
          "kmod-mvpp2"
          "kmod-fsl-dpaa1-net"
          "kmod-fsl-dpaa2-net"
          "kmod-fsl-enetc-net"
          "kmod-dwmac-imx"
          "kmod-fsl-fec"
          "kmod-dwmac-rockchip"
          "kmod-dwmac-sun8i"
          "kmod-phy-aquantia"
          "kmod-phy-broadcom"
          "kmod-phy-marvell"
          "kmod-phy-marvell-10g"
          "kmod-sfp"
          "kmod-atlantic"
          "kmod-bcmgenet"
          "kmod-octeontx2-net"
          "kmod-renesas-net-avb"
          "kmod-phy-realtek"
          "kmod-phy-smsc"
        ];
      };
    };
  };
  kmods."6.12.122-1-8646580d821d9cb3d509e8c62ee897a4" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv7/kmods/6.12.122-1-8646580d821d9cb3d509e8c62ee897a4/";
    sourceInfo = {
      hash = "sha256-e1kPrqc2OLAhcdyQ+sjaLi6vt/i+zxuIjxWrS0/KRXQ=";
      name = "kmods-armsr_armv7-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv7/kmods/6.12.122-1-8646580d821d9cb3d509e8c62ee897a4/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv7/packages/";
    sourceInfo = {
      hash = "sha256-IeNdDNStw2WYC/8NRHqXrS2x7pUNvfV3yMAG68RPqsA=";
      name = "armsr_armv7-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv7/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a15_neon-vfpv4";
  feeds = import ./../../../packages/arm_cortex-a15_neon-vfpv4.nix;
}
