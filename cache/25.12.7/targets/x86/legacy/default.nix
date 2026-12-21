# 25.12.7 x86/legacy
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/legacy/";
  sha256sums = {
    hash = "sha256-J36KKfo8HOA4uteALmPqmdJD96q9bgk7uavhkzUwktQ=";
    name = "x86_legacy-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/legacy/sha256sums";
  };
  imagebuilder = {
    sha256 = "62ddfaa40f8fcd0e0a57a101e516b6d9c0683af53acb88df0a18be5c8111f8cc";
    filename = "openwrt-imagebuilder-25.12.7-x86-legacy.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-SjNzcFFNA2B++/oCFSFJO95zDSUQwQDRzxcODZBXDa0=";
    name = "x86_legacy-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/legacy/profiles.json";
  };
  profiles.extract = {
    arch_packages = "i386_pentium-mmx";
    linux_kernel = {
      release = "1";
      vermagic = "eb671606c5f64442185ad52fc4324808";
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
    kmods_target = "6.12.122-1-eb671606c5f64442185ad52fc4324808";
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
          "kmod-drm-i915"
        ];
      };
    };
  };
  kmods."6.12.122-1-eb671606c5f64442185ad52fc4324808" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/legacy/kmods/6.12.122-1-eb671606c5f64442185ad52fc4324808/";
    sourceInfo = {
      hash = "sha256-6XxDyAMrdHL/1SRC+4lxeXBJ+F4xYrhBk72wfbdZKZ4=";
      name = "kmods-x86_legacy-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/legacy/kmods/6.12.122-1-eb671606c5f64442185ad52fc4324808/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/legacy/packages/";
    sourceInfo = {
      hash = "sha256-sI95WumRDlVHnm3jSmIrvezKXhMmdN4uBLof2PVIpMo=";
      name = "x86_legacy-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/legacy/packages/packages.adb";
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
