# 25.12.7 ipq40xx/chromium
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/chromium/";
  sha256sums = {
    hash = "sha256-/WwdobojM2jdVf6KldyF+nDjhAbvzI/fQOJ0qdo1d8o=";
    name = "ipq40xx_chromium-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/chromium/sha256sums";
  };
  imagebuilder = {
    sha256 = "8dad0a9b1ee74481839e54bfd98e330fcf58990d6694136c64285cb4d91854e8";
    filename = "openwrt-imagebuilder-25.12.7-ipq40xx-chromium.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-Moj+dUDzkK8uvmAGzZLQSrnhi7FOP9qUDyhvsLXsz1o=";
    name = "ipq40xx_chromium-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/chromium/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "82c6f194f8470c4affe052043c255a90";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "ath10k-board-qca4019"
      "ath10k-firmware-qca4019-ct"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "firewall4"
      "fstools"
      "kmod-ath10k-ct"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nft-offload"
      "kmod-usb-dwc3"
      "kmod-usb-dwc3-qcom"
      "kmod-usb3"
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
    kmods_target = "6.12.122-1-82c6f194f8470c4affe052043c255a90";
    profiles = {
      google_wifi = {
        device_packages = [
          "partx-utils"
          "mkf2fs"
          "e2fsprogs"
          "kmod-fs-ext4"
          "kmod-fs-f2fs"
          "kmod-google-firmware"
          "kmod-ramoops"
        ];
      };
    };
  };
  kmods."6.12.122-1-82c6f194f8470c4affe052043c255a90" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/chromium/kmods/6.12.122-1-82c6f194f8470c4affe052043c255a90/";
    sourceInfo = {
      hash = "sha256-cDGDpUrPz4m7C30fa2Hcp3iePxicGJXvvVV39FXtYyI=";
      name = "kmods-ipq40xx_chromium-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/chromium/kmods/6.12.122-1-82c6f194f8470c4affe052043c255a90/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/chromium/packages/";
    sourceInfo = {
      hash = "sha256-qD0MNCQXiqhA6fvDNR6eaNKsdoa/269dHXHm86z8GlQ=";
      name = "ipq40xx_chromium-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/chromium/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a7_neon-vfpv4";
  feeds = import ./../../../packages/arm_cortex-a7_neon-vfpv4.nix;
}
