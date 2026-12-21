# 25.12.7 bcm27xx/bcm2708
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2708/";
  sha256sums = {
    hash = "sha256-jWQ6TW245fy63HWE5Ss4q547TYgJgJgU38H5zKpo+fs=";
    name = "bcm27xx_bcm2708-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2708/sha256sums";
  };
  imagebuilder = {
    sha256 = "203ccbbfd52b175a90a3d346457c54724be97de3e0a9f2c131001c31cb2f75ac";
    filename = "openwrt-imagebuilder-25.12.7-bcm27xx-bcm2708.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-QpRcao5xPnXHiIcNeRYu1HN8yVhtlI9xaBLX3t6UaZQ=";
    name = "bcm27xx_bcm2708-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2708/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_arm1176jzf-s_vfp";
    linux_kernel = {
      release = "1";
      vermagic = "e0bca0981cbcc0df82963db83db09c11";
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
    kmods_target = "6.12.122-1-e0bca0981cbcc0df82963db83db09c11";
    profiles = {
      rpi = {
        device_packages = [
          "cypress-firmware-43430-sdio"
          "brcmfmac-nvram-43430-sdio"
          "kmod-brcmfmac"
          "wpad-basic-mbedtls"
          "kmod-i2c-bcm2835"
          "kmod-spi-bcm2835"
          "kmod-spi-bcm2835-aux"
        ];
      };
    };
  };
  kmods."6.12.122-1-e0bca0981cbcc0df82963db83db09c11" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2708/kmods/6.12.122-1-e0bca0981cbcc0df82963db83db09c11/";
    sourceInfo = {
      hash = "sha256-h9NFxtPknqDsh5TkcrOXE/7IJWJzZq5Xd4JBOfvhZTM=";
      name = "kmods-bcm27xx_bcm2708-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2708/kmods/6.12.122-1-e0bca0981cbcc0df82963db83db09c11/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2708/packages/";
    sourceInfo = {
      hash = "sha256-HCLzF4ztuxFWen0eIHQByO8Mr82cqEntAlZPJli65Cg=";
      name = "bcm27xx_bcm2708-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2708/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_arm1176jzf-s_vfp";
  feeds = import ./../../../packages/arm_arm1176jzf-s_vfp.nix;
}
