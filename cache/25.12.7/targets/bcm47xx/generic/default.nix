# 25.12.7 bcm47xx/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/generic/";
  sha256sums = {
    hash = "sha256-c+hZSDrX5/qKeejGUTCwSS/AbDtcNBqRjD8ytwAZ0t0=";
    name = "bcm47xx_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "eca2c0c1b676eb618870f0e3d81672f2aac5a7bd87735d120093600d0d47fbc1";
    filename = "openwrt-imagebuilder-25.12.7-bcm47xx-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-ujYhXdwJUgBkI+rkzxtiIx3Gj+kRvrRz0eg2akOha40=";
    name = "bcm47xx_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mipsel_mips32";
    linux_kernel = {
      release = "1";
      vermagic = "f542704532c8ffaee73f90e7e0ebca77";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "firewall4"
      "fstools"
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
      "nvram"
      "odhcp6c"
      "odhcpd-ipv6only"
      "otrx"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "swconfig"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
      "wpad-basic-mbedtls"
    ];
    kmods_target = "6.12.122-1-f542704532c8ffaee73f90e7e0ebca77";
    profiles = {
      linksys_e3000-v1 = {
        device_packages = [
          "kmod-bgmac"
          "kmod-b43"
          "kmod-usb-ohci"
          "kmod-usb2"
        ];
      };
      linksys_wrt610n-v1 = {
        device_packages = [
          "kmod-tg3"
          "kmod-b43"
          "kmod-usb-ohci"
          "kmod-usb2"
        ];
      };
      linksys_wrt610n-v2 = {
        device_packages = [
          "kmod-bgmac"
          "kmod-b43"
          "kmod-usb-ohci"
          "kmod-usb2"
        ];
      };
      standard = {
        device_packages = [
          "kmod-b44"
          "kmod-bgmac"
          "kmod-tg3"
        ];
      };
    };
  };
  kmods."6.12.122-1-f542704532c8ffaee73f90e7e0ebca77" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/generic/kmods/6.12.122-1-f542704532c8ffaee73f90e7e0ebca77/";
    sourceInfo = {
      hash = "sha256-gWisEcwjrO7HFCjwr4lZE/L13AwYHUB1h5NZ3clL8Hk=";
      name = "kmods-bcm47xx_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/generic/kmods/6.12.122-1-f542704532c8ffaee73f90e7e0ebca77/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/generic/packages/";
    sourceInfo = {
      hash = "sha256-olv9L+Q8JMAuy9KDqznfbMCO79CT2SA4Q9nxJgtvV80=";
      name = "bcm47xx_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mipsel_mips32";
  feeds = import ./../../../packages/mipsel_mips32.nix;
}
