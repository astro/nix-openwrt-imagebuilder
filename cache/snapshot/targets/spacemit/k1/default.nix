# snapshot spacemit/k1
{
  baseUrl = "https://downloads.openwrt.org/snapshots/targets/spacemit/k1/";
  sha256sums = {
    hash = "sha256-KLzD0GqpLV//xjvMJ+KMEDhSSrUP+kV3KJ1iyBekej8=";
    name = "spacemit_k1-sha256sums";
    url = "https://downloads.openwrt.org/snapshots/targets/spacemit/k1/sha256sums";
  };
  imagebuilder = {
    sha256 = "cc5aa7613041d7d4d4bd50539802c200b2f7424d48ab938066558ea273514159";
    filename = "openwrt-imagebuilder-spacemit-k1.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-kn7yjW9Cg3UA4d4YHt9/VlYzE8KqO7TjS4mcabCuH7o=";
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
      hash = "sha256-lxirYPLxJnezh1X4SZLkoa14BiZ5l9MPL5wbPDfUXrI=";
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
      hash = "sha256-1S59SZ3MVaQtbMnTL5+cxfp2PkXy59+RD/VSG2r3R/8=";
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
