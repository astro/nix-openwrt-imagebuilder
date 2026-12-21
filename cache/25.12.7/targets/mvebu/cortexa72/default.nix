# 25.12.7 mvebu/cortexa72
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mvebu/cortexa72/";
  sha256sums = {
    hash = "sha256-IScz3wgldCdZvS24HC1ZqLek7YJgThMNFKGOoa7lf0Y=";
    name = "mvebu_cortexa72-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mvebu/cortexa72/sha256sums";
  };
  imagebuilder = {
    sha256 = "0f099537994a63fe280fd3138e90d87ce92ff3d780ed241baeb6da0a4382d34a";
    filename = "openwrt-imagebuilder-25.12.7-mvebu-cortexa72.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-nvKuZBBLpuQEJaNyOeLH2dVZlnlz7p3m7zWJFwAaE5Q=";
    name = "mvebu_cortexa72-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mvebu/cortexa72/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a72";
    linux_kernel = {
      release = "1";
      vermagic = "215d65c7e90c1a5d8f8714c6d193e317";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "e2fsprogs"
      "ethtool"
      "firewall4"
      "fstools"
      "kmod-gpio-button-hotplug"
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
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-215d65c7e90c1a5d8f8714c6d193e317";
    profiles = {
      checkpoint_v-80 = {
        device_packages = [
          "kmod-dsa-mv88e6xxx"
          "kmod-hwmon-nct7802"
          "kmod-rtc-ds1307"
        ];
      };
      checkpoint_v-81 = {
        device_packages = [
          "kmod-dsa-mv88e6xxx"
          "kmod-hwmon-nct7802"
          "kmod-rtc-ds1307"
        ];
      };
      globalscale_mochabin = {
        device_packages = [ "kmod-dsa-mv88e6xxx" ];
      };
      iei_puzzle-m901 = {
        device_packages = [ "kmod-rtc-ds1307" ];
      };
      iei_puzzle-m902 = {
        device_packages = [ "kmod-rtc-ds1307" ];
      };
      marvell_armada7040-db = {
        device_packages = [ ];
      };
      marvell_armada8040-db = {
        device_packages = [ ];
      };
      marvell_clearfog-gt-8k = {
        device_packages = [
          "kmod-i2c-mux-pca954x"
          "kmod-crypto-hw-safexcel"
        ];
      };
      marvell_macchiatobin-doubleshot = {
        device_packages = [ "kmod-i2c-mux-pca954x" ];
      };
      marvell_macchiatobin-singleshot = {
        device_packages = [ "kmod-i2c-mux-pca954x" ];
      };
      mikrotik_rb5009 = {
        device_packages = [
          "kmod-i2c-gpio"
          "yafut"
          "kmod-dsa-mv88e6xxx"
        ];
      };
      solidrun_clearfog-pro = {
        device_packages = [
          "kmod-i2c-mux-pca954x"
          "kmod-dsa-mv88e6xxx"
        ];
      };
    };
  };
  kmods."6.12.122-1-215d65c7e90c1a5d8f8714c6d193e317" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mvebu/cortexa72/kmods/6.12.122-1-215d65c7e90c1a5d8f8714c6d193e317/";
    sourceInfo = {
      hash = "sha256-pImvkkLWijX7Ub6Z8CnkjSZMUfBlo0YdEihz8ekIkk0=";
      name = "kmods-mvebu_cortexa72-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mvebu/cortexa72/kmods/6.12.122-1-215d65c7e90c1a5d8f8714c6d193e317/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mvebu/cortexa72/packages/";
    sourceInfo = {
      hash = "sha256-Idy42GdqbYsJTxaYHIwOzluNrnHTmZ9Ytjv7M4tb0SQ=";
      name = "mvebu_cortexa72-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mvebu/cortexa72/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "aarch64_cortex-a72";
  feeds = import ./../../../packages/aarch64_cortex-a72.nix;
}
