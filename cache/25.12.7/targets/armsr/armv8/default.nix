# 25.12.7 armsr/armv8
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv8/";
  sha256sums = {
    hash = "sha256-+wvpNxVy3Oj86ag5vX3eePGuNBTvKDOWc3KC5Nb1HTk=";
    name = "armsr_armv8-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv8/sha256sums";
  };
  imagebuilder = {
    sha256 = "cff6d6166369d36a9f60c51a74860e9b9bd5ca3293bacfb100d6f9adb120bc13";
    filename = "openwrt-imagebuilder-25.12.7-armsr-armv8.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-0CJaeZAzTk8rLoEyUR/KFCKBoPvsngioJE2LW7de4M8=";
    name = "armsr_armv8-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv8/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "a239bdf48854e0057928df5473b82f3c";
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
      "kmod-fs-vfat"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-a239bdf48854e0057928df5473b82f3c";
    profiles = {
      generic = {
        device_packages = [
          "kmod-amazon-ena"
          "kmod-e1000e"
          "kmod-vmxnet3"
          "kmod-rtc-rx8025"
          "kmod-i2c-mux-pca954x"
          "kmod-gpio-pca953x"
          "partx-utils"
          "kmod-wdt-sp805"
          "kmod-mvneta"
          "kmod-mvpp2"
          "kmod-fsl-dpaa1-net"
          "kmod-fsl-dpaa2-net"
          "kmod-fsl-enetc-net"
          "kmod-dwmac-imx"
          "kmod-fsl-fec"
          "kmod-dwmac-rockchip"
          "kmod-dwmac-sun8i"
          "kmod-phy-aquantia"
          "kmod-phy-broadcom"
          "kmod-phy-marvell"
          "kmod-phy-marvell-10g"
          "kmod-sfp"
          "kmod-atlantic"
          "kmod-bcmgenet"
          "kmod-octeontx2-net"
          "kmod-renesas-net-avb"
          "kmod-phy-realtek"
          "kmod-phy-smsc"
          "kmod-thunderx-net"
        ];
      };
    };
  };
  kmods."6.12.122-1-a239bdf48854e0057928df5473b82f3c" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv8/kmods/6.12.122-1-a239bdf48854e0057928df5473b82f3c/";
    sourceInfo = {
      hash = "sha256-wnPS/hxb7xKaD+MoHfF452krrvwCqLy9wgdt68yTXdQ=";
      name = "kmods-armsr_armv8-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv8/kmods/6.12.122-1-a239bdf48854e0057928df5473b82f3c/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv8/packages/";
    sourceInfo = {
      hash = "sha256-etaLAS6Nf0dDhaJZQo62xgBBaYpdy+jyO+XKr1o/sB4=";
      name = "armsr_armv8-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/armsr/armv8/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "aarch64_generic";
  feeds = import ./../../../packages/aarch64_generic.nix;
}
