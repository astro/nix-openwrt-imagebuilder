# 25.12.7 bcm27xx/bcm2710
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2710/";
  sha256sums = {
    hash = "sha256-k/l3lu5B25tFlcVy5WC/gCZD1pB2qLERLcF8JBWBW7g=";
    name = "bcm27xx_bcm2710-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2710/sha256sums";
  };
  imagebuilder = {
    sha256 = "40363857897ed89b2b4985db2b8f325ddbd9026217e38e657d109aff4ecc4110";
    filename = "openwrt-imagebuilder-25.12.7-bcm27xx-bcm2710.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-Bhd/V02yuyDNjNidUFItG4gPQ/v3l8D8ih3U14W11Tc=";
    name = "bcm27xx_bcm2710-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2710/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a53";
    linux_kernel = {
      release = "1";
      vermagic = "68c03b5e857c3c00a67c131e942fe10f";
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
    kmods_target = "6.12.122-1-68c03b5e857c3c00a67c131e942fe10f";
    profiles = {
      rpi-3 = {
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
  kmods."6.12.122-1-68c03b5e857c3c00a67c131e942fe10f" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2710/kmods/6.12.122-1-68c03b5e857c3c00a67c131e942fe10f/";
    sourceInfo = {
      hash = "sha256-geWhcdsrEZ89WToHlNo+62fWD6mmhvBQuqKHIYtQ9X8=";
      name = "kmods-bcm27xx_bcm2710-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2710/kmods/6.12.122-1-68c03b5e857c3c00a67c131e942fe10f/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2710/packages/";
    sourceInfo = {
      hash = "sha256-QdcjppCRKYWPBiP8Rw48+wNiO3n3T0x6G5KIqYTUruU=";
      name = "bcm27xx_bcm2710-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2710/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "aarch64_cortex-a53";
  feeds = import ./../../../packages/aarch64_cortex-a53.nix;
}
