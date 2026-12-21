# 25.12.7 mediatek/mt7629
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7629/";
  sha256sums = {
    hash = "sha256-a5vxtK0F25Cu9zTodEJ0l/H5hCchPHM4bSzl9Y9O1j8=";
    name = "mediatek_mt7629-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7629/sha256sums";
  };
  imagebuilder = {
    sha256 = "b58cff7e9cd6d38ef229addf2869e7035eae66e041704d1b502bdeae8cd49660";
    filename = "openwrt-imagebuilder-25.12.7-mediatek-mt7629.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-xElIK/a4VLQpb6eaSl/c8ysLzNoE2hdDCauBV/GOqP8=";
    name = "mediatek_mt7629-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7629/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7";
    linux_kernel = {
      release = "1";
      vermagic = "4c1a9a3928545c6ea558d5624da7a07f";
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
      "kmod-leds-gpio"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-4c1a9a3928545c6ea558d5624da7a07f";
    profiles = {
      iptime_a6004mx = {
        device_packages = [
          "kmod-usb3"
          "uboot-envtools"
        ];
      };
      linksys_ea7500-v3 = {
        device_packages = [
          "kmod-usb3"
          "uboot-envtools"
        ];
      };
      mediatek_mt7629-rfb = {
        device_packages = [ "swconfig" ];
      };
      netgear_ex6250-v2 = {
        device_packages = [ "uboot-envtools" ];
      };
      tplink_eap225-v5 = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-4c1a9a3928545c6ea558d5624da7a07f" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7629/kmods/6.12.122-1-4c1a9a3928545c6ea558d5624da7a07f/";
    sourceInfo = {
      hash = "sha256-aoN9hxmrsHMKaWdfYwRuctr8sx6z+FMIsLCJxeUpw60=";
      name = "kmods-mediatek_mt7629-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7629/kmods/6.12.122-1-4c1a9a3928545c6ea558d5624da7a07f/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7629/packages/";
    sourceInfo = {
      hash = "sha256-62MpKoSf2HjSAzDJTgOhqg+pJWsqBCaozzPiumrBqzI=";
      name = "mediatek_mt7629-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mediatek/mt7629/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a7";
  feeds = import ./../../../packages/arm_cortex-a7.nix;
}
