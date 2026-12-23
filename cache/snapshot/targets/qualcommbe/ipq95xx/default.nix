# snapshot qualcommbe/ipq95xx
{
  baseUrl = "https://downloads.openwrt.org/snapshots/targets/qualcommbe/ipq95xx/";
  sha256sums = {
    hash = "sha256-CtsijqGaCJKkhS+XfgvVPDK9PDce4azoKDRRLA5DWVo=";
    name = "qualcommbe_ipq95xx-sha256sums";
    url = "https://downloads.openwrt.org/snapshots/targets/qualcommbe/ipq95xx/sha256sums";
  };
  imagebuilder = {
    sha256 = "7a67e125bc1869f4eac868d7e47b19737a54ca86031417acc24369a86be79356";
    filename = "openwrt-imagebuilder-qualcommbe-ipq95xx.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-8LQRgLu7Ep5ioBz6Jn9RzkmxixDp82by3G1lwU4T5ro=";
    name = "qualcommbe_ipq95xx-profiles.json";
    url = "https://downloads.openwrt.org/snapshots/targets/qualcommbe/ipq95xx/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a53";
    linux_kernel = {
      release = "1";
      vermagic = "164b4d576c56838e0b5f3816e0002693";
      version = "6.18.68";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "e2fsprogs"
      "firewall4"
      "fstools"
      "kmod-fs-ext4"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nft-offload"
      "kmod-qcom-ppe"
      "kmod-usb-dwc3"
      "kmod-usb-dwc3-qcom"
      "kmod-usb3"
      "libc"
      "libgcc"
      "libustream-mbedtls"
      "logd"
      "losetup"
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
    kmods_target = "6.18.68-1-164b4d576c56838e0b5f3816e0002693";
    profiles = {
      "8devices_kiwi-dvk" = {
        device_packages = [
          "kmod-ath12k"
          "ath12k-firmware-qcn9274"
          "ipq-wifi-8devices_kiwi"
          "f2fsck"
          "mkf2fs"
          "kmod-sfp"
          "kmod-phy-maxlinear"
          "kmod-phy-realtek"
          "rtl826x-firmware"
        ];
      };
      askey_sbe1v1k = {
        device_packages = [
          "ath12k-firmware-qcn9274"
          "f2fsck"
          "ipq-wifi-askey_sbe1v1k"
          "kmod-ath12k"
          "kmod-hwmon-pwmfan"
          "kmod-leds-pwm"
          "kmod-phy-realtek"
          "mkf2fs"
          "rtl826x-firmware"
        ];
      };
      jiorouter_ax6000-jidu6111 = {
        device_packages = [
          "kmod-ath11k-ahb"
          "kmod-ath11k-pci"
          "ath11k-firmware-ipq9574"
          "ath11k-firmware-qcn9074"
          "ipq-wifi-jiorouter_ax6000-jidu6111"
        ];
      };
      jiorouter_ax6000-jidu6411 = {
        device_packages = [
          "kmod-ath11k-ahb"
          "kmod-ath11k-pci"
          "ath11k-firmware-ipq9574"
          "ath11k-firmware-qcn9074"
          "ipq-wifi-jiorouter_ax6000-jidu6411"
        ];
      };
      jiorouter_ax6000-jidu6611 = {
        device_packages = [
          "kmod-ath11k-ahb"
          "kmod-ath11k-pci"
          "ath11k-firmware-ipq9574"
          "ath11k-firmware-qcn9074"
          "ipq-wifi-jiorouter_ax6000-jidu6611"
        ];
      };
      jiorouter_ax6000-jidu6711 = {
        device_packages = [
          "kmod-ath11k-ahb"
          "kmod-ath11k-pci"
          "ath11k-firmware-ipq9574"
          "ath11k-firmware-qcn9074"
          "ipq-wifi-jiorouter_ax6000-jidu6711"
        ];
      };
      jiorouter_ax6000-jidu6811 = {
        device_packages = [
          "kmod-ath11k-ahb"
          "kmod-ath11k-pci"
          "ath11k-firmware-ipq9574"
          "ath11k-firmware-qcn9074"
          "ipq-wifi-jiorouter_ax6000-jidu6811"
        ];
      };
      jiorouter_ax6000-jidu6911 = {
        device_packages = [
          "kmod-ath11k-ahb"
          "kmod-ath11k-pci"
          "ath11k-firmware-ipq9574"
          "ath11k-firmware-qcn9074"
          "ipq-wifi-jiorouter_ax6000-jidu6911"
        ];
      };
      linksys_ln6001 = {
        device_packages = [
          "bluetooth-uart"
          "kmod-leds-pwm"
          "kmod-fs-f2fs"
          "mkf2fs"
          "f2fsck"
        ];
      };
      qcom_rdp433 = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.18.68-1-164b4d576c56838e0b5f3816e0002693" = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/qualcommbe/ipq95xx/kmods/6.18.68-1-164b4d576c56838e0b5f3816e0002693/";
    sourceInfo = {
      hash = "sha256-KAL6PtnzqF9U7nUG8zJj3ZPYEoGGiuvx0fo/R4Z/aWM=";
      name = "kmods-qualcommbe_ipq95xx-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/qualcommbe/ipq95xx/kmods/6.18.68-1-164b4d576c56838e0b5f3816e0002693/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/qualcommbe/ipq95xx/packages/";
    sourceInfo = {
      hash = "sha256-xHecRc7RfzJz3cCGSRFRMgyOBalUHL+B60twoCoXiP0=";
      name = "qualcommbe_ipq95xx-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/qualcommbe/ipq95xx/packages/packages.adb";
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
