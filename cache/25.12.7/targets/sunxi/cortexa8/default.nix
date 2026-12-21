# 25.12.7 sunxi/cortexa8
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/cortexa8/";
  sha256sums = {
    hash = "sha256-Ha1fxCoiu+LZDUx747QG51VMiGVWOGRq3fkR2DJgwzg=";
    name = "sunxi_cortexa8-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/cortexa8/sha256sums";
  };
  imagebuilder = {
    sha256 = "9dc1964a59c4f747e17ba20e330f31c4961d087182c451188e51778c2fa339e2";
    filename = "openwrt-imagebuilder-25.12.7-sunxi-cortexa8.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-gZsU1FIwzUWZe2UKFLaUmNdQDykey5Wz7HE1mFhQB9g=";
    name = "sunxi_cortexa8-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/cortexa8/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a8_vfpv3";
    linux_kernel = {
      release = "1";
      vermagic = "0be83c8db09bc37d72c19d28c4c336d3";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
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
      "partx-utils"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-0be83c8db09bc37d72c19d28c4c336d3";
    profiles = {
      cubietech_a10-cubieboard = {
        device_packages = [
          "kmod-ata-sunxi"
          "kmod-sun4i-emac"
          "kmod-rtc-sunxi"
        ];
      };
      haoyu_a10-marsboard = {
        device_packages = [
          "kmod-ata-core"
          "kmod-ata-sunxi"
          "kmod-sun4i-emac"
          "kmod-rtc-sunxi"
          "kmod-sound-core"
          "kmod-sound-soc-sunxi"
        ];
      };
      linksprite_a10-pcduino = {
        device_packages = [
          "kmod-sun4i-emac"
          "kmod-rtc-sunxi"
          "kmod-rtl8192cu"
        ];
      };
      olimex_a10-olinuxino-lime = {
        device_packages = [
          "kmod-ata-sunxi"
          "kmod-sun4i-emac"
          "kmod-rtc-sunxi"
        ];
      };
      olimex_a13-olinuxino = {
        device_packages = [ "kmod-rtl8192cu" ];
      };
    };
  };
  kmods."6.12.122-1-0be83c8db09bc37d72c19d28c4c336d3" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/cortexa8/kmods/6.12.122-1-0be83c8db09bc37d72c19d28c4c336d3/";
    sourceInfo = {
      hash = "sha256-mdn7fJO45LNuVNR20IuJ0vaYJ/q1xShu9Q6oy+FkoYE=";
      name = "kmods-sunxi_cortexa8-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/cortexa8/kmods/6.12.122-1-0be83c8db09bc37d72c19d28c4c336d3/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/cortexa8/packages/";
    sourceInfo = {
      hash = "sha256-+Bh1g2kF0eUMn5iTsjHGD6QkObvQhE/GutRVSx4dHVQ=";
      name = "sunxi_cortexa8-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/cortexa8/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a8_vfpv3";
  feeds = import ./../../../packages/arm_cortex-a8_vfpv3.nix;
}
