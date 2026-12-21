# 25.12.7 octeon/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/octeon/generic/";
  sha256sums = {
    hash = "sha256-Yeezs+/MY5N2rde9IyR59h4hdrDCHWvNNrre0r31n6s=";
    name = "octeon_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/octeon/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "55a036490efb2cf62119dcdefc70618fb0c15fc1b784eb3dbd3d9d64032f71f2";
    filename = "openwrt-imagebuilder-25.12.7-octeon-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-W1pvxY1SuaGID7zN24BKdRTUkiii3w1eXzG0QcDIIO0=";
    name = "octeon_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/octeon/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips64_octeonplus";
    linux_kernel = {
      release = "1";
      vermagic = "b8f97db5b9866a2b8b2ce4e5d439f91e";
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
      "kmod-usb-dwc3-octeon"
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
    kmods_target = "6.12.122-1-b8f97db5b9866a2b8b2ce4e5d439f91e";
    profiles = {
      cisco_vedge1000 = {
        device_packages = [
          "blkid"
          "kmod-hwmon-jc42"
          "kmod-hwmon-max6697"
          "kmod-of-mdio"
          "kmod-rtc-ds1307"
          "kmod-usb-dwc3"
          "kmod-usb-storage-uas"
          "kmod-usb3"
          "sfdisk"
          "uboot-envtools"
        ];
      };
      generic = {
        device_packages = [ ];
      };
      itus_shield-router = {
        device_packages = [ ];
      };
      ubnt_edgerouter = {
        device_packages = [ ];
      };
      ubnt_edgerouter-4 = {
        device_packages = [
          "kmod-gpio-button-hotplug"
          "kmod-leds-gpio"
          "kmod-of-mdio"
          "kmod-sfp"
          "kmod-usb3"
          "kmod-usb-dwc3"
          "kmod-usb-storage-uas"
        ];
      };
      ubnt_edgerouter-6p = {
        device_packages = [
          "kmod-gpio-button-hotplug"
          "kmod-leds-gpio"
          "kmod-of-mdio"
          "kmod-sfp"
          "kmod-usb3"
          "kmod-usb-dwc3"
          "kmod-usb-storage-uas"
        ];
      };
      ubnt_edgerouter-lite = {
        device_packages = [ ];
      };
      ubnt_unifi-usg = {
        device_packages = [
          "kmod-gpio-button-hotplug"
          "kmod-leds-gpio"
        ];
      };
    };
  };
  kmods."6.12.122-1-b8f97db5b9866a2b8b2ce4e5d439f91e" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/octeon/generic/kmods/6.12.122-1-b8f97db5b9866a2b8b2ce4e5d439f91e/";
    sourceInfo = {
      hash = "sha256-OzPGupqt2rBnHRBOLf8XokL67yfFrk+GnOWg8wYDe4U=";
      name = "kmods-octeon_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/octeon/generic/kmods/6.12.122-1-b8f97db5b9866a2b8b2ce4e5d439f91e/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/octeon/generic/packages/";
    sourceInfo = {
      hash = "sha256-nfntF8zSr622Qp4LibHHuoHDrCzshkVIJTRbYNQo/i8=";
      name = "octeon_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/octeon/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mips64_octeonplus";
  feeds = import ./../../../packages/mips64_octeonplus.nix;
}
