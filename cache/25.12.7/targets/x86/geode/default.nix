# 25.12.7 x86/geode
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/geode/";
  sha256sums = {
    hash = "sha256-l1X0Wwjc5MiQUOZqSQgtcfikBJrByDJk0yBIaTwiIUU=";
    name = "x86_geode-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/geode/sha256sums";
  };
  imagebuilder = {
    sha256 = "5611825f1d8af2a9bdd856b4ea5a356e2326d279709194ba1861e8dc096990f4";
    filename = "openwrt-imagebuilder-25.12.7-x86-geode.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-IgGRPL/+FKHdM92ZTQxDjxBrOgiC8xR+Bwy12v5y/vU=";
    name = "x86_geode-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/geode/profiles.json";
  };
  profiles.extract = {
    arch_packages = "i386_pentium-mmx";
    linux_kernel = {
      release = "1";
      vermagic = "77892e42e71bd65392651f8d6bca21ba";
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
    kmods_target = "6.12.122-1-77892e42e71bd65392651f8d6bca21ba";
    profiles = {
      generic = {
        device_packages = [
          "kmod-crypto-cbc"
          "kmod-crypto-ecb"
          "kmod-crypto-hw-geode"
          "kmod-ledtrig-gpio"
        ];
      };
      geos = {
        device_packages = [
          "kmod-crypto-cbc"
          "kmod-crypto-ecb"
          "kmod-crypto-hw-geode"
          "kmod-ledtrig-gpio"
          "br2684ctl"
          "flashrom"
          "kmod-hwmon-lm90"
          "kmod-mppe"
          "kmod-pppoa"
          "kmod-usb-ohci-pci"
          "linux-atm"
          "ppp-mod-pppoa"
          "pppdump"
          "pppstats"
          "soloscli"
          "tc"
        ];
      };
    };
  };
  kmods."6.12.122-1-77892e42e71bd65392651f8d6bca21ba" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/geode/kmods/6.12.122-1-77892e42e71bd65392651f8d6bca21ba/";
    sourceInfo = {
      hash = "sha256-yPtzFFqS7kVdwEqzI8xWLuzem7kdL8bQoCn2+cpazdw=";
      name = "kmods-x86_geode-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/geode/kmods/6.12.122-1-77892e42e71bd65392651f8d6bca21ba/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/geode/packages/";
    sourceInfo = {
      hash = "sha256-1YyHDeok71gxwWJGP85Dh/aTY4Ok8X91LIX2IQ5lU68=";
      name = "x86_geode-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/geode/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "i386_pentium-mmx";
  feeds = import ./../../../packages/i386_pentium-mmx.nix;
}
