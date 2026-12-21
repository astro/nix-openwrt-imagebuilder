# 25.12.7 layerscape/armv7
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/layerscape/armv7/";
  sha256sums = {
    hash = "sha256-UjT7C+THl8PGGs/iHDZs3zdh/gjOWt/QRNGlSr4OmG8=";
    name = "layerscape_armv7-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/layerscape/armv7/sha256sums";
  };
  imagebuilder = {
    sha256 = "9e399e22e7c6852095adecdd90c66c4bc03146f4b21fef0d752d75737532258f";
    filename = "openwrt-imagebuilder-25.12.7-layerscape-armv7.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-A9sqO1qt/kNoAbIfzEfBH04JqADwG3Bf+do54lX1qEw=";
    name = "layerscape_armv7-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/layerscape/armv7/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "a63ef6c726e849c7b90cbac0671fede8";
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
      "kmod-usb-dwc3"
      "kmod-usb-storage"
      "kmod-usb3"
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
      "urngd"
    ];
    kmods_target = "6.12.122-1-a63ef6c726e849c7b90cbac0671fede8";
    profiles = {
      fsl_ls1021a-iot-sdboot = {
        device_packages = [ ];
      };
      fsl_ls1021a-twr = {
        device_packages = [ ];
      };
      fsl_ls1021a-twr-sdboot = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-a63ef6c726e849c7b90cbac0671fede8" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/layerscape/armv7/kmods/6.12.122-1-a63ef6c726e849c7b90cbac0671fede8/";
    sourceInfo = {
      hash = "sha256-tBRIPNj/36SwwNS+B8eCZ3IJAdCskLAUHn1sD1d5YRo=";
      name = "kmods-layerscape_armv7-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/layerscape/armv7/kmods/6.12.122-1-a63ef6c726e849c7b90cbac0671fede8/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/layerscape/armv7/packages/";
    sourceInfo = {
      hash = "sha256-MqdYue4XtslLOfYgigaXRwV6om3pnKUljM6p00jSxAk=";
      name = "layerscape_armv7-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/layerscape/armv7/packages/packages.adb";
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
