# 25.12.7 mpc85xx/p1010
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1010/";
  sha256sums = {
    hash = "sha256-fXBi98yv2UyGeNPRGusHuN+84co85hD9zHVjIYq2b3E=";
    name = "mpc85xx_p1010-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1010/sha256sums";
  };
  imagebuilder = {
    sha256 = "1b3d5d935eff0d3d83a3df72152ff602fc6b399780823febe935b737d01de630";
    filename = "openwrt-imagebuilder-25.12.7-mpc85xx-p1010.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-2vuHFGnD4CSzNE/h5sadBBLnAOhRJ1X0yBt8lqyHkCw=";
    name = "mpc85xx_p1010-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1010/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_8548";
    linux_kernel = {
      release = "1";
      vermagic = "1c9c314c10cc12f2fe17e96864ab25d2";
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
      "kmod-ath9k"
      "kmod-crypto-hw-talitos"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nft-offload"
      "kmod-usb2"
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
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
      "wpad-basic-mbedtls"
    ];
    kmods_target = "6.12.122-1-1c9c314c10cc12f2fe17e96864ab25d2";
    profiles = {
      aerohive_br200-wp = {
        device_packages = [ ];
      };
      enterasys_ws-ap3715i = {
        device_packages = [ ];
      };
      sophos_red-15w-rev1 = {
        device_packages = [ ];
      };
      tplink_tl-wdr4900-v1 = {
        device_packages = [ "kmod-usb-ledtrig-usbport" ];
      };
      watchguard_firebox-t10 = {
        device_packages = [
          "kmod-rtc-s35390a"
          "kmod-eeprom-at24"
        ];
      };
      watchguard_firebox-t15 = {
        device_packages = [
          "kmod-rtc-s35390a"
          "kmod-eeprom-at24"
        ];
      };
    };
  };
  kmods."6.12.122-1-1c9c314c10cc12f2fe17e96864ab25d2" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1010/kmods/6.12.122-1-1c9c314c10cc12f2fe17e96864ab25d2/";
    sourceInfo = {
      hash = "sha256-Tpqq2sQDNAALXFhbRsTkKj+j+qjqmdqlZoDcELLzVXA=";
      name = "kmods-mpc85xx_p1010-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1010/kmods/6.12.122-1-1c9c314c10cc12f2fe17e96864ab25d2/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1010/packages/";
    sourceInfo = {
      hash = "sha256-6s9vG+KUCuI8CFm712+DMeSADKA1HkXtkYi+SRfDjFk=";
      name = "mpc85xx_p1010-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1010/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "powerpc_8548";
  feeds = import ./../../../packages/powerpc_8548.nix;
}
