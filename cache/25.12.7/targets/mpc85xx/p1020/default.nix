# 25.12.7 mpc85xx/p1020
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1020/";
  sha256sums = {
    hash = "sha256-o6O/5mIW6efdwuWPhOnDarI3dK1D16dlW6QauRByla0=";
    name = "mpc85xx_p1020-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1020/sha256sums";
  };
  imagebuilder = {
    sha256 = "71383a250bc6aae99651d2990560fe6c38f700d171ff5c5bf5ce3fe4c73a9337";
    filename = "openwrt-imagebuilder-25.12.7-mpc85xx-p1020.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-g7LL0k+1Xio969aTO6qnH5qEHS7TPY0BccRLCdrxMCQ=";
    name = "mpc85xx_p1020-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1020/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_8548";
    linux_kernel = {
      release = "1";
      vermagic = "f13029cf92f62203cb5524ba985cd033";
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
    kmods_target = "6.12.122-1-f13029cf92f62203cb5524ba985cd033";
    profiles = {
      aerohive_hiveap-330 = {
        device_packages = [
          "kmod-tpm-i2c-atmel"
          "kmod-hwmon-lm70"
        ];
      };
      enterasys_ws-ap3710i = {
        device_packages = [ ];
      };
      extreme-networks_ws-ap3825i = {
        device_packages = [
          "kmod-ath10k-ct"
          "ath10k-firmware-qca988x-ct"
        ];
      };
      hpe_msm460 = {
        device_packages = [ ];
      };
      ocedo_panda = {
        device_packages = [ "kmod-rtc-ds1307" ];
      };
    };
  };
  kmods."6.12.122-1-f13029cf92f62203cb5524ba985cd033" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1020/kmods/6.12.122-1-f13029cf92f62203cb5524ba985cd033/";
    sourceInfo = {
      hash = "sha256-WA9ziE8xWrRcGTNMk5SV40BaszeoajI9dBBQXj04T3E=";
      name = "kmods-mpc85xx_p1020-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1020/kmods/6.12.122-1-f13029cf92f62203cb5524ba985cd033/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1020/packages/";
    sourceInfo = {
      hash = "sha256-lNbQfk+b4h580dxCTgRKx39GzNfryTWd+HnbVArtKmQ=";
      name = "mpc85xx_p1020-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p1020/packages/packages.adb";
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
