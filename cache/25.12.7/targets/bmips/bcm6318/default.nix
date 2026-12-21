# 25.12.7 bmips/bcm6318
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6318/";
  sha256sums = {
    hash = "sha256-12vfHg89oRQKAOrE3S6bUieMOy97eVEswK+UzDJiTH8=";
    name = "bmips_bcm6318-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6318/sha256sums";
  };
  imagebuilder = {
    sha256 = "d8cf49c397e2bd7beb1c764326b0a25f642117bfad489f91e6febc3a91bc24ac";
    filename = "openwrt-imagebuilder-25.12.7-bmips-bcm6318.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-gVIkP+LI83kXIcn2bOk5wZP6IZF2d+XiEEzGL2zkiKY=";
    name = "bmips_bcm6318-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6318/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_mips32";
    linux_kernel = {
      release = "1";
      vermagic = "f20afcb1eb07d09ee836c5e8001abf4d";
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
    kmods_target = "6.12.122-1-f20afcb1eb07d09ee836c5e8001abf4d";
    profiles = {
      comtrend_ar-5315u = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-b43"
          "wpad-basic-mbedtls"
          "broadcom-43217-sprom"
          "kmod-leds-bcm6328"
        ];
      };
      tp-link_td-w8968-v3 = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-b43"
          "wpad-basic-mbedtls"
          "broadcom-43217-sprom"
          "kmod-leds-bcm6328"
        ];
      };
    };
  };
  kmods."6.12.122-1-f20afcb1eb07d09ee836c5e8001abf4d" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6318/kmods/6.12.122-1-f20afcb1eb07d09ee836c5e8001abf4d/";
    sourceInfo = {
      hash = "sha256-MZR5DyYTT8WDLgOrbamgowmuqKWbFhbGr1Q8B89nzyI=";
      name = "kmods-bmips_bcm6318-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6318/kmods/6.12.122-1-f20afcb1eb07d09ee836c5e8001abf4d/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6318/packages/";
    sourceInfo = {
      hash = "sha256-w1g0YBbJB0Y+PQ3wydjkpE3TyuhGJkMqjI59DUUGTC8=";
      name = "bmips_bcm6318-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6318/packages/packages.adb";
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
