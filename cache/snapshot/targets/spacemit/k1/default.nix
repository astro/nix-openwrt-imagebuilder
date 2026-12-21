# snapshot spacemit/k1
{
  baseUrl = "https://downloads.openwrt.org/snapshots/targets/spacemit/k1/";
  sha256sums = {
    hash = "sha256-w3/Py1Y2JvEItZUJOQVlKB6VH4JrFEm6q6rpGD5/brw=";
    name = "spacemit_k1-sha256sums";
    url = "https://downloads.openwrt.org/snapshots/targets/spacemit/k1/sha256sums";
  };
  imagebuilder = {
    sha256 = "b2cc9b2af0700b3d29ea6f518c0ffecfdc585cd0d55617f47399f36bbc4815c9";
    filename = "openwrt-imagebuilder-spacemit-k1.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-/8aq2ldqGTd8QZCoXgZCAnFUpbwGgJKMuJzNxHBAoLI=";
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
      hash = "sha256-H2xFxHA8UKz22SaaHxBtgbWgyV+S3C/XzisRMTVnZ2c=";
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
      hash = "sha256-3zNe1WXU8LJ9XJ24nPwu6EDeDijRhZM1DZMw7ehygnQ=";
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
