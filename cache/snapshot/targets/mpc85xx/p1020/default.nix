# snapshot mpc85xx/p1020
{
  baseUrl = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1020/";
  sha256sums = {
    hash = "sha256-vRcUmk9Lyx9bZUMdUPB5V+GzglFODq6EvIJJrYCS0D8=";
    name = "mpc85xx_p1020-sha256sums";
    url = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1020/sha256sums";
  };
  imagebuilder = {
    sha256 = "43dc690cb0a77ad6884e551b2453e7ea13f65e25d12ee1e7fc72e700dae676d0";
    filename = "openwrt-imagebuilder-mpc85xx-p1020.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-MmFqLE4t/bBYEyVAUyuU3BYp59ZSMULb5LpHyRxHGLw=";
    name = "mpc85xx_p1020-profiles.json";
    url = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1020/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_8548";
    linux_kernel = {
      release = "1";
      vermagic = "5501989737f1d83a3f05d912dddfa936";
      version = "6.18.68";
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
      "ustp"
      "wpad-basic-mbedtls"
    ];
    kmods_target = "6.18.68-1-5501989737f1d83a3f05d912dddfa936";
    profiles = {
      aerohive_hiveap-330 = {
        device_packages = [
          "kmod-tpm-i2c-atmel"
          "kmod-hwmon-lm70"
          "kmod-phy-at803x"
          "kmod-crypto-hw-talitos"
        ];
      };
      enterasys_ws-ap3710i = {
        device_packages = [
          "kmod-phy-at803x"
          "kmod-crypto-hw-talitos"
        ];
      };
      extreme-networks_ws-ap3825i = {
        device_packages = [
          "kmod-ath10k-ct"
          "ath10k-firmware-qca988x-ct"
          "kmod-phy-at803x"
          "kmod-crypto-hw-talitos"
        ];
      };
      hpe_msm460 = {
        device_packages = [
          "kmod-phy-marvell"
          "kmod-crypto-hw-talitos"
        ];
      };
      ocedo_panda = {
        device_packages = [
          "kmod-rtc-ds1307"
          "kmod-dsa-b53-mdio"
          "kmod-phy-broadcom"
          "kmod-crypto-hw-talitos"
        ];
      };
    };
  };
  kmods."6.18.68-1-5501989737f1d83a3f05d912dddfa936" = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1020/kmods/6.18.68-1-5501989737f1d83a3f05d912dddfa936/";
    sourceInfo = {
      hash = "sha256-SDPoOAHj5Wz7w2cEu+LbFbxgfpTAJch1bveEXJjF5Do=";
      name = "kmods-mpc85xx_p1020-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1020/kmods/6.18.68-1-5501989737f1d83a3f05d912dddfa936/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1020/packages/";
    sourceInfo = {
      hash = "sha256-uj5fjYkHMgg5iBgGW25X8xQh5Y1GXeptw4DjSCebcEc=";
      name = "mpc85xx_p1020-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1020/packages/packages.adb";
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
