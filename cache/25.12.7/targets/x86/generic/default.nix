# 25.12.7 x86/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/generic/";
  sha256sums = {
    hash = "sha256-yW8BJCm3e+5sq26XuC6ksJFnUjfdRzz2/lfXCw84NXA=";
    name = "x86_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "e72f0510601ea0d2eb508e276c5f00780a03f7a692ac192a95166859a34272a8";
    filename = "openwrt-imagebuilder-25.12.7-x86-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-qmlUbbUhR4ZPVp9t2H78G6ys0uaFDBQp9YU9vZSFsMc=";
    name = "x86_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "i386_pentium4";
    linux_kernel = {
      release = "1";
      vermagic = "329acfb1be94874eb0eb5aa6f2487d60";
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
      "grub2-bios-setup"
      "kmod-button-hotplug"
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
    kmods_target = "6.12.122-1-329acfb1be94874eb0eb5aa6f2487d60";
    profiles = {
      generic = {
        device_packages = [
          "kmod-3c59x"
          "kmod-8139too"
          "kmod-e100"
          "kmod-e1000"
          "kmod-natsemi"
          "kmod-ne2k-pci"
          "kmod-pcnet32"
          "kmod-r8169"
          "kmod-sis900"
          "kmod-tg3"
          "kmod-via-rhine"
          "kmod-via-velocity"
          "kmod-forcedeth"
          "kmod-fs-vfat"
          "kmod-drm-i915"
        ];
      };
    };
  };
  kmods."6.12.122-1-329acfb1be94874eb0eb5aa6f2487d60" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/generic/kmods/6.12.122-1-329acfb1be94874eb0eb5aa6f2487d60/";
    sourceInfo = {
      hash = "sha256-I8IFLD/vMGlMXOXdbjpLcxuxmBMdn1vRqPDME0glOzI=";
      name = "kmods-x86_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/generic/kmods/6.12.122-1-329acfb1be94874eb0eb5aa6f2487d60/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/generic/packages/";
    sourceInfo = {
      hash = "sha256-JnzXOfd6FhIkgSMo+kYC1hZAVhQ5Pr5Sf/lZFG8C5j8=";
      name = "x86_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "i386_pentium4";
  feeds = import ./../../../packages/i386_pentium4.nix;
}
