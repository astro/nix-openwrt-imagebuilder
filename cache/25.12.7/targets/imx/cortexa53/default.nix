# 25.12.7 imx/cortexa53
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa53/";
  sha256sums = {
    hash = "sha256-ZyjDFYGtqDvcjP3Y/KJopl23dkjC56KNtb8joS17GBs=";
    name = "imx_cortexa53-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa53/sha256sums";
  };
  imagebuilder = {
    sha256 = "749d1abe94a9d992e2127a9879af8f7ef3cc963a96cdcee660f60dd7260e3610";
    filename = "openwrt-imagebuilder-25.12.7-imx-cortexa53.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-RyfCZ5ehOyyKZE6Soyq5cGeFkWNQKyOvIHxLT9+cXvc=";
    name = "imx_cortexa53-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa53/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a53";
    linux_kernel = {
      release = "1";
      vermagic = "9ea8d5c24b225186df8d83fb603083b6";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "blkid"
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
    kmods_target = "6.12.122-1-9ea8d5c24b225186df8d83fb603083b6";
    profiles = {
      gateworks_venice = {
        device_packages = [
          "kmod-hwmon-gsc"
          "kmod-rtc-ds1672"
          "kmod-eeprom-at24"
          "kmod-gpio-button-hotplug"
          "kmod-leds-gpio"
          "kmod-pps-gpio"
          "kmod-lan743x"
          "kmod-sky2"
          "kmod-iio-st_accel-i2c"
          "kmod-can"
          "kmod-can-flexcan"
          "kmod-can-mcp251x"
        ];
      };
      imx8m = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-9ea8d5c24b225186df8d83fb603083b6" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa53/kmods/6.12.122-1-9ea8d5c24b225186df8d83fb603083b6/";
    sourceInfo = {
      hash = "sha256-bv9edIHEANuz4LKyfKXrYmL/H/kGjL7YwgFVCyze4EQ=";
      name = "kmods-imx_cortexa53-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa53/kmods/6.12.122-1-9ea8d5c24b225186df8d83fb603083b6/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa53/packages/";
    sourceInfo = {
      hash = "sha256-/kEgN96qVq+Qgf1dYFp0zCzTa6gTQaIPpKL4aRms8zU=";
      name = "imx_cortexa53-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/imx/cortexa53/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "aarch64_cortex-a53";
  feeds = import ./../../../packages/aarch64_cortex-a53.nix;
}
