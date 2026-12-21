# 25.12.7 bcm27xx/bcm2712
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2712/";
  sha256sums = {
    hash = "sha256-7QxXxZ3tlrqIJneDysKnwN53d/3FzQn/3lwtlg3l600=";
    name = "bcm27xx_bcm2712-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2712/sha256sums";
  };
  imagebuilder = {
    sha256 = "15678af3a1f6257e02c58fe823fc5331b825f19f9d575f80b12febc11f7ec781";
    filename = "openwrt-imagebuilder-25.12.7-bcm27xx-bcm2712.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-I/6YyPKF19gajFtxuZmmAycdsre17lZeye3it8ElMv4=";
    name = "bcm27xx_bcm2712-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2712/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a76";
    linux_kernel = {
      release = "1";
      vermagic = "4e72e1b29e3bb72a4561201b2b114f7b";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "bcm27xx-gpu-fw"
      "bcm27xx-utils"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "e2fsprogs"
      "firewall4"
      "fstools"
      "kmod-fs-vfat"
      "kmod-nft-offload"
      "kmod-nls-cp437"
      "kmod-nls-iso8859-1"
      "kmod-sound-arm-bcm2835"
      "kmod-sound-core"
      "kmod-usb-hid"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
    ];
    kmods_target = "6.12.122-1-4e72e1b29e3bb72a4561201b2b114f7b";
    profiles = {
      rpi-5 = {
        device_packages = [
          "cypress-firmware-43455-sdio"
          "brcmfmac-nvram-43455-sdio"
          "kmod-brcmfmac"
          "wpad-basic-mbedtls"
          "kmod-i2c-bcm2835"
          "kmod-spi-bcm2835"
          "kmod-i2c-brcmstb"
          "kmod-i2c-designware-platform"
          "kmod-spi-dw-mmio"
          "kmod-hwmon-pwmfan"
          "kmod-thermal"
          "kmod-usb-net-lan78xx"
          "kmod-usb-net-rtl8152"
          "kmod-r8169"
        ];
      };
    };
  };
  kmods."6.12.122-1-4e72e1b29e3bb72a4561201b2b114f7b" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2712/kmods/6.12.122-1-4e72e1b29e3bb72a4561201b2b114f7b/";
    sourceInfo = {
      hash = "sha256-kC+JCgDC1yJ3IAFTyawdk8XvgAYBvaxn700SVF6kLww=";
      name = "kmods-bcm27xx_bcm2712-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2712/kmods/6.12.122-1-4e72e1b29e3bb72a4561201b2b114f7b/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2712/packages/";
    sourceInfo = {
      hash = "sha256-VBlXnJPniyGStfdkirc7BUgsFMj590BlRHbW4t2tdec=";
      name = "bcm27xx_bcm2712-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2712/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "aarch64_cortex-a76";
  feeds = import ./../../../packages/aarch64_cortex-a76.nix;
}
