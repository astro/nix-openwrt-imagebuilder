# 25.12.7 microchipsw/lan969x
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/microchipsw/lan969x/";
  sha256sums = {
    hash = "sha256-6RcNFjj4keTZIfL7RIXuSkz5UOb2vu6iW3a7G0jMjKU=";
    name = "microchipsw_lan969x-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/microchipsw/lan969x/sha256sums";
  };
  imagebuilder = {
    sha256 = "02089d7db26cd3762fb52115f3d8022a118d49d7a9b4e2bdacbfa56457dbed72";
    filename = "openwrt-imagebuilder-25.12.7-microchipsw-lan969x.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-bZod0/fU3vj0xnwZOfZL6m7WHXcJd3myrsEi+UVW9Mk=";
    name = "microchipsw_lan969x-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/microchipsw/lan969x/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a53";
    linux_kernel = {
      release = "1";
      vermagic = "5e97d2e92293786c9bc5d7314aa2447d";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dcb"
      "dnsmasq"
      "dropbear"
      "e2fsprogs"
      "ethtool-full"
      "f2fs-tools"
      "firewall4"
      "fstools"
      "ip-bridge"
      "kmod-fs-ext4"
      "kmod-fs-f2fs"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nft-offload"
      "kmod-phy-micrel"
      "kmod-sfp"
      "kmod-sparx5-switch"
      "kmod-usb-dwc3"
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
    ];
    kmods_target = "6.12.122-1-5e97d2e92293786c9bc5d7314aa2447d";
    profiles = {
      microchip_ev23x71a = {
        device_packages = [ "kmod-i2c-mux-gpio" ];
      };
      novarq_tactical-1000 = {
        device_packages = [
          "kmod-i2c-mux-gpio"
          "kmod-gpio-pwm"
          "kmod-hwmon-pwmfan"
          "kmod-hwmon-gpiofan"
          "kmod-rtc-ds1307"
          "kmod-hwmon-lm75"
        ];
      };
    };
  };
  kmods."6.12.122-1-5e97d2e92293786c9bc5d7314aa2447d" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/microchipsw/lan969x/kmods/6.12.122-1-5e97d2e92293786c9bc5d7314aa2447d/";
    sourceInfo = {
      hash = "sha256-oa8T0AvF/RmNtszJese1Ow2KdeWPy4rA5Gi1N6fks3c=";
      name = "kmods-microchipsw_lan969x-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/microchipsw/lan969x/kmods/6.12.122-1-5e97d2e92293786c9bc5d7314aa2447d/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/microchipsw/lan969x/packages/";
    sourceInfo = {
      hash = "sha256-Y2zTl4Pogodl3/yzs11TbI9TykYBuwbbXoedvko8ULM=";
      name = "microchipsw_lan969x-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/microchipsw/lan969x/packages/packages.adb";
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
