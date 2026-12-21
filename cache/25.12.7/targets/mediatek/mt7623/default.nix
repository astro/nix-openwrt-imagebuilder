# 25.12.7 mediatek/mt7623
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7623/";
  sha256sums = {
    hash = "sha256-/PitLh107vx5cQnBP/rlVp2axYnwJuiHq7vgjh5ToXc=";
    name = "mediatek_mt7623-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7623/sha256sums";
  };
  imagebuilder = {
    sha256 = "6907e122c7d6f289e7f45289adfa014516eb20bfc2fe3fe16a4183c2e124348a";
    filename = "openwrt-imagebuilder-25.12.7-mediatek-mt7623.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-67mi/SQtCSLB2ZBlyaVI5mlGoYi/2a+ZOY3RNNKquEs=";
    name = "mediatek_mt7623-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7623/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "1a0849990f07adce40a35a2b9a620863";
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
      "kmod-crypto-hw-safexcel"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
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
    kmods_target = "6.12.122-1-1a0849990f07adce40a35a2b9a620863";
    profiles = {
      bananapi_bpi-r2 = {
        device_packages = [
          "mkf2fs"
          "e2fsprogs"
          "kmod-usb3"
          "kmod-ata-ahci"
        ];
      };
      unielec_u7623-02 = {
        device_packages = [
          "kmod-fs-vfat"
          "kmod-nls-cp437"
          "kmod-nls-iso8859-1"
          "kmod-mmc"
          "mkf2fs"
          "e2fsprogs"
          "kmod-usb-ohci"
          "kmod-usb2"
          "kmod-usb3"
          "kmod-ata-ahci"
        ];
      };
      unielec_u7623-02-emmc-512m-legacy = {
        device_packages = [
          "kmod-fs-vfat"
          "kmod-nls-cp437"
          "kmod-nls-iso8859-1"
          "kmod-mmc"
          "mkf2fs"
          "e2fsprogs"
          "kmod-usb-ohci"
          "kmod-usb2"
          "kmod-usb3"
          "kmod-ata-ahci"
          "partx-utils"
        ];
      };
    };
  };
  kmods."6.12.122-1-1a0849990f07adce40a35a2b9a620863" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7623/kmods/6.12.122-1-1a0849990f07adce40a35a2b9a620863/";
    sourceInfo = {
      hash = "sha256-NDN207yBzkd7B/voyODyFd8i3sHEZctRXnbgkSSToSE=";
      name = "kmods-mediatek_mt7623-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7623/kmods/6.12.122-1-1a0849990f07adce40a35a2b9a620863/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7623/packages/";
    sourceInfo = {
      hash = "sha256-qMvlJ/9GkJqdwsD1voxmcyRcacFdce8ZYTwt9oI8Z8k=";
      name = "mediatek_mt7623-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7623/packages/packages.adb";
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
