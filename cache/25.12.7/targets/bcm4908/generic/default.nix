# 25.12.7 bcm4908/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm4908/generic/";
  sha256sums = {
    hash = "sha256-OqBdEKvmMAMs44N6VceaNd/tdysI/Wnd0CsgKap/oL8=";
    name = "bcm4908_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm4908/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "66f87f4f300baa8ada911cc40cb0f8cd21afdb73a7343014617b722e97433c9b";
    filename = "openwrt-imagebuilder-25.12.7-bcm4908-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-nUxJU7TCko0NXxls8RSdegexG/AQzsQGN7RFumvkKpI=";
    name = "bcm4908_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm4908/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a53";
    linux_kernel = {
      release = "1";
      vermagic = "b8a8fa8f4fbbd6ae7292fee0669b8b40";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "bcm4908img"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "fdt-utils"
      "firewall4"
      "fstools"
      "kmod-gpio-button-hotplug"
      "kmod-nft-offload"
      "kmod-usb-ledtrig-usbport"
      "kmod-usb-ohci"
      "kmod-usb2"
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
    ];
    kmods_target = "6.12.122-1-b8a8fa8f4fbbd6ae7292fee0669b8b40";
    profiles = {
      asus_gt-ac5300 = {
        device_packages = [ ];
      };
      netgear_r8000p = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-b8a8fa8f4fbbd6ae7292fee0669b8b40" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm4908/generic/kmods/6.12.122-1-b8a8fa8f4fbbd6ae7292fee0669b8b40/";
    sourceInfo = {
      hash = "sha256-pk/Ktm+nLVYqS+Go0OPw1lp7viR/HVRBp1NcCcdCtLI=";
      name = "kmods-bcm4908_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm4908/generic/kmods/6.12.122-1-b8a8fa8f4fbbd6ae7292fee0669b8b40/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm4908/generic/packages/";
    sourceInfo = {
      hash = "sha256-j0z+oxWpCqFDvKi/u9OduAg8kdzHIQpWc1DGtBzbSpc=";
      name = "bcm4908_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm4908/generic/packages/packages.adb";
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
