# 25.12.7 ipq40xx/mikrotik
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/mikrotik/";
  sha256sums = {
    hash = "sha256-FVTHzYUXxBudpBZkVSJsfJqsyKlO0JbLMRXZUC92VcU=";
    name = "ipq40xx_mikrotik-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/mikrotik/sha256sums";
  };
  imagebuilder = {
    sha256 = "e2dda712e992231ff1a8fc8e93455cb434aff3bb038d28e6463c9b30ac52939c";
    filename = "openwrt-imagebuilder-25.12.7-ipq40xx-mikrotik.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-+6Hl6yb+XVTUBpvKJCsj5hTNCN/tKjFG/9ahrBVNo4U=";
    name = "ipq40xx_mikrotik-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/mikrotik/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "85349a2030e954d9ade74e93f160e618";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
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
    kmods_target = "6.12.122-1-85349a2030e954d9ade74e93f160e618";
    profiles = {
      mikrotik_cap-ac = {
        device_packages = [
          "-kmod-ath10k-ct"
          "kmod-ath10k-ct-smallbuffers"
        ];
      };
      mikrotik_hap-ac2 = {
        device_packages = [
          "-kmod-ath10k-ct"
          "kmod-ath10k-ct-smallbuffers"
        ];
      };
      mikrotik_hap-ac3 = {
        device_packages = [ "kmod-ledtrig-gpio" ];
      };
      mikrotik_hap-ac3-lte6-kit = {
        device_packages = [
          "kmod-ledtrig-gpio"
          "kmod-usb-acm"
          "kmod-usb-net-rndis"
        ];
      };
      mikrotik_lhgg-60ad = {
        device_packages = [
          "-kmod-ath10k-ct"
          "-ath10k-firmware-qca4019-ct"
          "kmod-wil6210"
        ];
      };
      mikrotik_sxtsq-5-ac = {
        device_packages = [ "rssileds" ];
      };
      mikrotik_wap-ac = {
        device_packages = [
          "-kmod-ath10k-ct"
          "kmod-ath10k-ct-smallbuffers"
        ];
      };
      mikrotik_wap-ac-lte = {
        device_packages = [
          "kmod-usb-net-qmi-wwan"
          "kmod-usb-serial-option"
          "uqmi"
          "kmod-usb-acm"
          "kmod-usb-net-rndis"
        ];
      };
      mikrotik_wap-r-ac = {
        device_packages = [
          "kmod-usb-net-qmi-wwan"
          "kmod-usb-serial-option"
          "uqmi"
          "kmod-usb-acm"
          "kmod-usb-net-rndis"
        ];
      };
    };
  };
  kmods."6.12.122-1-85349a2030e954d9ade74e93f160e618" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/mikrotik/kmods/6.12.122-1-85349a2030e954d9ade74e93f160e618/";
    sourceInfo = {
      hash = "sha256-+Vy+VLfku+Fu6Xqqi7kLAuRZ00/nnm8rdwGoC3R9VbM=";
      name = "kmods-ipq40xx_mikrotik-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/mikrotik/kmods/6.12.122-1-85349a2030e954d9ade74e93f160e618/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/mikrotik/packages/";
    sourceInfo = {
      hash = "sha256-uDjE8LeWdPgK6YwBY7UEPBfzZbpqp0qNT36aspSZQHo=";
      name = "ipq40xx_mikrotik-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/ipq40xx/mikrotik/packages/packages.adb";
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
