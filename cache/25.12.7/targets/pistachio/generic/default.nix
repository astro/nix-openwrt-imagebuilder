# 25.12.7 pistachio/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/pistachio/generic/";
  sha256sums = {
    hash = "sha256-CTqpx13juSRt2xOrzzjqhjQ69m3t+5DHwtYh5iP1U0A=";
    name = "pistachio_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/pistachio/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "4742bc186757500a5cb6b04be06462e0a60a311d1251fec8400cb105acd53915";
    filename = "openwrt-imagebuilder-25.12.7-pistachio-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-ORB3tWKFPsd2XVaNgg8Z5Jfa38FrG0Liu21OF1/nLlY=";
    name = "pistachio_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/pistachio/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mipsel_24kc_24kf";
    linux_kernel = {
      release = "1";
      vermagic = "b3b69b5c8ea9c5455f912401b6faf667";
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
      "kmod-gpio-button-hotplug"
      "kmod-nft-offload"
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
    ];
    kmods_target = "6.12.122-1-b3b69b5c8ea9c5455f912401b6faf667";
    profiles = {
      img_creator-ci40 = {
        device_packages = [
          "kmod-tpm-i2c-infineon"
          "kmod-ca8210"
          "wpan-tools"
        ];
      };
    };
  };
  kmods."6.12.122-1-b3b69b5c8ea9c5455f912401b6faf667" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/pistachio/generic/kmods/6.12.122-1-b3b69b5c8ea9c5455f912401b6faf667/";
    sourceInfo = {
      hash = "sha256-eZGNZa4msXo6KuRe9JnL3DXJmNyHL35py7VUOo64FgY=";
      name = "kmods-pistachio_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/pistachio/generic/kmods/6.12.122-1-b3b69b5c8ea9c5455f912401b6faf667/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/pistachio/generic/packages/";
    sourceInfo = {
      hash = "sha256-b703BNDY41+9vNmSm5zBOdytJVAi9tYIcOPH71S3dKA=";
      name = "pistachio_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/pistachio/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mipsel_24kc_24kf";
  feeds = import ./../../../packages/mipsel_24kc_24kf.nix;
}
