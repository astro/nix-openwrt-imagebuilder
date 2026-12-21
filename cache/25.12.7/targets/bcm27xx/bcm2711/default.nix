# 25.12.7 bcm27xx/bcm2711
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2711/";
  sha256sums = {
    hash = "sha256-q0VrR+0ldNQ7SYSP3Ka+A5GMjzzhEdTcz4yW9AcNXao=";
    name = "bcm27xx_bcm2711-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2711/sha256sums";
  };
  imagebuilder = {
    sha256 = "962c4590e333a2f20c44963d295ddd9bca5e35e9d3582b0b0fbd938e9d546717";
    filename = "openwrt-imagebuilder-25.12.7-bcm27xx-bcm2711.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-pecY2h7+AiuSrQDjKFnNVQMSs7NprY+fMGVEplJFS54=";
    name = "bcm27xx_bcm2711-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2711/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a72";
    linux_kernel = {
      release = "1";
      vermagic = "131b7da9586335d6f9e9f69d4613707d";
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
    kmods_target = "6.12.122-1-131b7da9586335d6f9e9f69d4613707d";
    profiles = {
      rpi-4 = {
        device_packages = [
          "cypress-firmware-43455-sdio"
          "brcmfmac-nvram-43455-sdio"
          "kmod-brcmfmac"
          "wpad-basic-mbedtls"
          "kmod-i2c-bcm2835"
          "kmod-spi-bcm2835"
          "kmod-spi-bcm2835-aux"
          "kmod-i2c-brcmstb"
          "kmod-usb-net-lan78xx"
          "kmod-usb-net-rtl8152"
          "kmod-r8169"
        ];
      };
    };
  };
  kmods."6.12.122-1-131b7da9586335d6f9e9f69d4613707d" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2711/kmods/6.12.122-1-131b7da9586335d6f9e9f69d4613707d/";
    sourceInfo = {
      hash = "sha256-28k4l6f9/6+iaIJWdUQuH8fU2VZAeNkaIE2bPQ6oiRE=";
      name = "kmods-bcm27xx_bcm2711-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2711/kmods/6.12.122-1-131b7da9586335d6f9e9f69d4613707d/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2711/packages/";
    sourceInfo = {
      hash = "sha256-hu3mH58PbWOYLfa3uAoceVDI4U81PgM9j4TI36583jU=";
      name = "bcm27xx_bcm2711-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm27xx/bcm2711/packages/packages.adb";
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
