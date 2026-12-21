# 25.12.7 bmips/bcm6362
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6362/";
  sha256sums = {
    hash = "sha256-+kGoFYleYyF1RO++v6QmlMFnZ+5sa7C4livVhKkd4Kw=";
    name = "bmips_bcm6362-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6362/sha256sums";
  };
  imagebuilder = {
    sha256 = "951d1cf33f80850a80111c486b6e36c7d932ed39e9d9ab1a2b2f0d4400be8d66";
    filename = "openwrt-imagebuilder-25.12.7-bmips-bcm6362.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-DF4JvRvt5ZJBKBLIe5eFTMrpIbcnRKhZ+zW5ff9111E=";
    name = "bmips_bcm6362-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6362/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_mips32";
    linux_kernel = {
      release = "1";
      vermagic = "7d09e644f605072eda6493d501f12ab7";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "ethtool"
      "firewall4"
      "fstools"
      "kmod-gpio-button-hotplug"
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
    kmods_target = "6.12.122-1-7d09e644f605072eda6493d501f12ab7";
    profiles = {
      huawei_hg253s-v2 = {
        device_packages = [
          "nand-utils"
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-leds-bcm6328"
          "kmod-leds-gpio"
        ];
      };
      netgear_dgnd3700-v2 = {
        device_packages = [
          "nand-utils"
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-b43"
          "wpad-basic-mbedtls"
          "kmod-leds-bcm6328"
          "kmod-leds-gpio"
        ];
      };
    };
  };
  kmods."6.12.122-1-7d09e644f605072eda6493d501f12ab7" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6362/kmods/6.12.122-1-7d09e644f605072eda6493d501f12ab7/";
    sourceInfo = {
      hash = "sha256-3vjDxeM15BrVCVmT05fP1ajcYhC0+pvcAHRX3e4MZys=";
      name = "kmods-bmips_bcm6362-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6362/kmods/6.12.122-1-7d09e644f605072eda6493d501f12ab7/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6362/packages/";
    sourceInfo = {
      hash = "sha256-hXy0/xCsvdF7lBrdTs0pTS2Xj9HGVWlSoZvD1p7bEk0=";
      name = "bmips_bcm6362-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6362/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mips_mips32";
  feeds = import ./../../../packages/mips_mips32.nix;
}
