# 25.12.7 ixp4xx/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/ixp4xx/generic/";
  sha256sums = {
    hash = "sha256-K+eq3ELYIrPZOX0+s86HfDarto4hIfbxV8GAM8vZPRU=";
    name = "ixp4xx_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/ixp4xx/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "56ac761cd2ca9579a93c528596473e176937737f104856c538a9e3d475727600";
    filename = "openwrt-imagebuilder-25.12.7-ixp4xx-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-JEpm1UI1RSDetUBxQvJUv0U8VfE6K+RpfcRqeZUXoKs=";
    name = "ixp4xx_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/ixp4xx/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "armeb_xscale";
    linux_kernel = {
      release = "1";
      vermagic = "ed86d5713320e45aa0dc6b524d15eba2";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "fconfig"
      "firewall4"
      "fstools"
      "kmod-crypto-hw-ixp4xx"
      "kmod-leds-gpio"
      "kmod-nft-offload"
      "kmod-usb-ledtrig-usbport"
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
    kmods_target = "6.12.122-1-ed86d5713320e45aa0dc6b524d15eba2";
    profiles = {
      dlink_dsm_g600_a = {
        device_packages = [
          "ixp4xx-microcode-ethernet"
          "kmod-rtc-pcf8563"
          "kmod-via-velocity"
          "kmod-ata-artop"
          "kmod-ath5k"
          "wpad-basic-mbedtls"
        ];
      };
      gateworks_avila = {
        device_packages = [
          "ixp4xx-microcode-ethernet"
          "kmod-rtc-ds1672"
          "kmod-eeprom-at24"
          "kmod-hwmon-ad7418"
        ];
      };
      gateworks_cambria = {
        device_packages = [
          "ixp4xx-microcode-ethernet"
          "kmod-rtc-ds1672"
          "kmod-eeprom-at24"
          "kmod-hwmon-ad7418"
        ];
      };
      iomega_nas100d = {
        device_packages = [
          "ixp4xx-microcode-ethernet"
          "kmod-rtc-pcf8563"
        ];
      };
      usrobotics_usr8200 = {
        device_packages = [
          "ixp4xx-microcode-ethernet"
          "kmod-rtc-r7301"
          "kmod-firewire"
          "kmod-firewire-ohci"
          "kmod-dsa-mv88e6060"
        ];
      };
    };
  };
  kmods."6.12.122-1-ed86d5713320e45aa0dc6b524d15eba2" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/ixp4xx/generic/kmods/6.12.122-1-ed86d5713320e45aa0dc6b524d15eba2/";
    sourceInfo = {
      hash = "sha256-gYwsoCAiY8Ou+I6Gj8ipNTc9XwOvkrr0lW+KiALojQU=";
      name = "kmods-ixp4xx_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/ixp4xx/generic/kmods/6.12.122-1-ed86d5713320e45aa0dc6b524d15eba2/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/ixp4xx/generic/packages/";
    sourceInfo = {
      hash = "sha256-cNOBrr8f4Kq7oluX5xOL4xeNysGYLf8yPCdburZcA4s=";
      name = "ixp4xx_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/ixp4xx/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "armeb_xscale";
  feeds = import ./../../../packages/armeb_xscale.nix;
}
