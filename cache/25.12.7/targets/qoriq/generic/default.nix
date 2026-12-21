# 25.12.7 qoriq/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/qoriq/generic/";
  sha256sums = {
    hash = "sha256-oR+QWlFH9pk0xG2RsscplCDGlI/7/LE358AGK73ziQU=";
    name = "qoriq_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/qoriq/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "bcb983506fd746888a10caa3a80c4e903f0dfac1dd49f4f41578575a6976aee4";
    filename = "openwrt-imagebuilder-25.12.7-qoriq-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-dqXFTMLBEqpncssc8gdcPBvG0YFthraLIjgAyR4Z8wg=";
    name = "qoriq_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/qoriq/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc64_e5500";
    linux_kernel = {
      release = "1";
      vermagic = "b790052cc2578d4f4efec7c5029f7c27";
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
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-b790052cc2578d4f4efec7c5029f7c27";
    profiles = {
      fsl_T4240RDB = {
        device_packages = [
          "kmod-eeprom-at24"
          "kmod-gpio-button-hotplug"
          "kmod-hwmon-w83793"
          "kmod-leds-gpio"
          "kmod-ptp-qoriq"
          "kmod-rtc-ds1374"
        ];
      };
      watchguard_firebox-m300 = {
        device_packages = [
          "kmod-gpio-button-hotplug"
          "kmod-hwmon-w83793"
          "kmod-leds-gpio"
          "kmod-ptp-qoriq"
          "kmod-rtc-rs5c372a"
          "kmod-tpm-i2c-atmel"
          "kmod-dsa-mv88e6xxx"
        ];
      };
    };
  };
  kmods."6.12.122-1-b790052cc2578d4f4efec7c5029f7c27" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/qoriq/generic/kmods/6.12.122-1-b790052cc2578d4f4efec7c5029f7c27/";
    sourceInfo = {
      hash = "sha256-ZaZqecAvFrukZxnEhz/oFfc9AAlZ9/04qNaa1FfnbxU=";
      name = "kmods-qoriq_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/qoriq/generic/kmods/6.12.122-1-b790052cc2578d4f4efec7c5029f7c27/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/qoriq/generic/packages/";
    sourceInfo = {
      hash = "sha256-Ss+la21dXEq9DsuW91ReuXkYguL1MTsSRZlTwmh4FbE=";
      name = "qoriq_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/qoriq/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "powerpc64_e5500";
  feeds = import ./../../../packages/powerpc64_e5500.nix;
}
