# 25.12.7 bmips/bcm6358
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6358/";
  sha256sums = {
    hash = "sha256-aRYa62NpnpHHL8q30sVt/uV1Buz0hmD+qymQQhfLreA=";
    name = "bmips_bcm6358-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6358/sha256sums";
  };
  imagebuilder = {
    sha256 = "21f89d919b06efab27699babc25c864becdbb095233ee7a04399d93eadff8f96";
    filename = "openwrt-imagebuilder-25.12.7-bmips-bcm6358.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-fgaTWJEZtGnTQ4hHKGkYgEtIFiqw7xGs6DS1fYuHEoM=";
    name = "bmips_bcm6358-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6358/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_mips32";
    linux_kernel = {
      release = "1";
      vermagic = "99a4fe29dfdc56dec4d2288bf8331213";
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
    kmods_target = "6.12.122-1-99a4fe29dfdc56dec4d2288bf8331213";
    profiles = {
      huawei_hg553 = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-b43"
          "wpad-basic-mbedtls"
          "kmod-leds-gpio"
        ];
      };
      huawei_hg556a-a = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-ath9k"
          "kmod-owl-loader"
          "wpad-basic-mbedtls"
          "kmod-leds-gpio"
        ];
      };
      huawei_hg556a-b = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-ath9k"
          "kmod-owl-loader"
          "wpad-basic-mbedtls"
          "kmod-leds-gpio"
        ];
      };
      huawei_hg556a-c = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-rt2800-pci"
          "wpad-basic-mbedtls"
          "kmod-leds-gpio"
        ];
      };
    };
  };
  kmods."6.12.122-1-99a4fe29dfdc56dec4d2288bf8331213" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6358/kmods/6.12.122-1-99a4fe29dfdc56dec4d2288bf8331213/";
    sourceInfo = {
      hash = "sha256-OvGFOjTU2/gF5aICew2Bvzaz0BU/IPJhFLqb2AGV5Bg=";
      name = "kmods-bmips_bcm6358-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6358/kmods/6.12.122-1-99a4fe29dfdc56dec4d2288bf8331213/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6358/packages/";
    sourceInfo = {
      hash = "sha256-Klm/ye6Dsarmhmw/T2GS9rs+fg+OHadB/h3Ul5W+wGk=";
      name = "bmips_bcm6358-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bmips/bcm6358/packages/packages.adb";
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
