# 25.12.7 stm32/stm32mp1
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/stm32/stm32mp1/";
  sha256sums = {
    hash = "sha256-p/iBBy9sb4OLMJqtKFx91AkbUMgmAxpRgfNuQ8rz+98=";
    name = "stm32_stm32mp1-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/stm32/stm32mp1/sha256sums";
  };
  imagebuilder = {
    sha256 = "c113584d7366607ce252283e9321a52ffcc34ff380aea37c074e0b0aa58d2de2";
    filename = "openwrt-imagebuilder-25.12.7-stm32-stm32mp1.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-3vabcZI5EKhgbnJsGv0aB7BfANM2WfCjT5gnA5F0W5o=";
    name = "stm32_stm32mp1-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/stm32/stm32mp1/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "d7cf83edeabd2b7c13b562be8fa1ceca";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "blockdev"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-d7cf83edeabd2b7c13b562be8fa1ceca";
    profiles = {
      stm32mp135f-dk = {
        device_packages = [
          "kmod-brcmfmac"
          "murata-firmware-43430-sdio"
          "murata-nvram-43430-sdio"
          "wpad-basic-mbedtls"
          "kmod-phy-stm32-usbphyc"
          "kmod-usb2"
          "kmod-usb-storage"
          "kmod-usb-ledtrig-usbport"
          "-mtd"
        ];
      };
      stm32mp157c-dk2 = {
        device_packages = [
          "kmod-brcmfmac"
          "murata-firmware-43430-sdio"
          "murata-nvram-43430-sdio"
          "wpad-basic-mbedtls"
          "kmod-phy-stm32-usbphyc"
          "kmod-usb2"
          "kmod-usb-storage"
          "kmod-usb-ledtrig-usbport"
          "-mtd"
        ];
      };
      stm32mp157c-dk2-scmi = {
        device_packages = [
          "kmod-brcmfmac"
          "murata-firmware-43430-sdio"
          "murata-nvram-43430-sdio"
          "wpad-basic-mbedtls"
          "kmod-phy-stm32-usbphyc"
          "kmod-usb2"
          "kmod-usb-storage"
          "kmod-usb-ledtrig-usbport"
          "-mtd"
        ];
      };
    };
  };
  kmods."6.12.122-1-d7cf83edeabd2b7c13b562be8fa1ceca" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/stm32/stm32mp1/kmods/6.12.122-1-d7cf83edeabd2b7c13b562be8fa1ceca/";
    sourceInfo = {
      hash = "sha256-dWsyXSosfi9YXudM4nPGMVwgs/tN2IpYhIAynl5gTIg=";
      name = "kmods-stm32_stm32mp1-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/stm32/stm32mp1/kmods/6.12.122-1-d7cf83edeabd2b7c13b562be8fa1ceca/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/stm32/stm32mp1/packages/";
    sourceInfo = {
      hash = "sha256-IseEZ+b8bLj4UEefMVxc8QTnHUliotaz1fEa6KXNODc=";
      name = "stm32_stm32mp1-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/stm32/stm32mp1/packages/packages.adb";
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
