# 25.12.7 omap/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/omap/generic/";
  sha256sums = {
    hash = "sha256-AXqqZK/3eeMUI2lfLa7gz92fi+BTbrXMfa5wje4sPmw=";
    name = "omap_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/omap/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "71d70afed7ac61e65ca39001be334e555a9e40ffa3bf888280205916a54d67eb";
    filename = "openwrt-imagebuilder-25.12.7-omap-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-Z0Siq7ERFDsjb2XtI9IFCOd9f/uConoY0a0vmthehe4=";
    name = "omap_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/omap/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a8_vfpv3";
    linux_kernel = {
      release = "1";
      vermagic = "1275058701647e9e12c3ea282382dcd2";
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-1275058701647e9e12c3ea282382dcd2";
    profiles = {
      ti_am335x-bone-black = {
        device_packages = [ ];
      };
      ti_am335x-evm = {
        device_packages = [ ];
      };
      ti_omap3-beagle = {
        device_packages = [
          "kmod-usb-net-asix"
          "kmod-usb-net-asix-ax88179"
          "kmod-usb-net-hso"
          "kmod-usb-net-kaweth"
          "kmod-usb-net-pegasus"
          "kmod-usb-net-mcs7830"
          "kmod-usb-net-smsc95xx"
          "kmod-usb-net-dm9601-ether"
        ];
      };
      ti_omap4-panda = {
        device_packages = [ "kmod-usb-net-smsc95xx" ];
      };
    };
  };
  kmods."6.12.122-1-1275058701647e9e12c3ea282382dcd2" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/omap/generic/kmods/6.12.122-1-1275058701647e9e12c3ea282382dcd2/";
    sourceInfo = {
      hash = "sha256-dGI/92JNtDYtRUqsXxZIWywME4aZiNMblUA3vTE3P+s=";
      name = "kmods-omap_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/omap/generic/kmods/6.12.122-1-1275058701647e9e12c3ea282382dcd2/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/omap/generic/packages/";
    sourceInfo = {
      hash = "sha256-2COFIx5BFgAOP73PytJol+yspRSAEZceaQuN8ncbNqI=";
      name = "omap_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/omap/generic/packages/packages.adb";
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
