# snapshot spacemit/k1
{
  baseUrl = "https://downloads.openwrt.org/snapshots/targets/spacemit/k1/";
  sha256sums = {
    hash = "sha256-8HxaM1oGb+VUI9pccAEQxU+SQqM7JKU2OVTrKELOzTo=";
    name = "spacemit_k1-sha256sums";
    url = "https://downloads.openwrt.org/snapshots/targets/spacemit/k1/sha256sums";
  };
  imagebuilder = {
    sha256 = "d78f54df83236f2dad041ef2d043ab78b0ac4cd22e2c69bdc6878241946e78c8";
    filename = "openwrt-imagebuilder-spacemit-k1.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-xF+UF76OTcQFUJX9uOzODKY8LlVdgfa/5Z7MWi9M1Wg=";
    name = "spacemit_k1-profiles.json";
    url = "https://downloads.openwrt.org/snapshots/targets/spacemit/k1/profiles.json";
  };
  profiles.extract = {
    arch_packages = "riscv64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "06ca5733ef6fc0804bb08bff98aeb81a";
      version = "6.18.68";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "f2fsck"
      "firewall4"
      "fstools"
      "kmod-fs-f2fs"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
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
      "ustp"
    ];
    kmods_target = "6.18.68-1-06ca5733ef6fc0804bb08bff98aeb81a";
    profiles = {
      generic = {
        device_packages = [
          "u-boot-spacemit_k1"
          "kmod-fs-vfat"
          "kmod-r8169"
        ];
      };
    };
  };
  kmods."6.18.68-1-06ca5733ef6fc0804bb08bff98aeb81a" = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/spacemit/k1/kmods/6.18.68-1-06ca5733ef6fc0804bb08bff98aeb81a/";
    sourceInfo = {
      hash = "sha256-8Y+pkoTB94XSUUWHneFMXLNJ1OGDCjJ4+V0y3sHc/X4=";
      name = "kmods-spacemit_k1-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/spacemit/k1/kmods/6.18.68-1-06ca5733ef6fc0804bb08bff98aeb81a/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/spacemit/k1/packages/";
    sourceInfo = {
      hash = "sha256-9LJMTKk094bBDhUmzbQQRGK+A+kjvnjyEpCynyoLg78=";
      name = "spacemit_k1-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/spacemit/k1/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "riscv64_generic";
  feeds = import ./../../../packages/riscv64_generic.nix;
}
