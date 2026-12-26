# snapshot mpc85xx/p1010
{
  baseUrl = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/";
  sha256sums = {
    hash = "sha256-S1eciExQiFDhVl0cw17mWtMj0tdzbBWwk3ptSArniM8=";
    name = "mpc85xx_p1010-sha256sums";
    url = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/sha256sums";
  };
  imagebuilder = {
    sha256 = "c7e3b9cdb4b9199f41e24f57c358dc33e772da744d950cb05811c5a8a006a3a6";
    filename = "openwrt-imagebuilder-mpc85xx-p1010.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-stOouEggsgHU8ZJe9RQqFP1wh0+aA1xwwh8KoZnRhiQ=";
    name = "mpc85xx_p1010-profiles.json";
    url = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_8548";
    linux_kernel = {
      release = "1";
      vermagic = "251e3705d9b6585ac74f284508a1bc7b";
      version = "6.18.68";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "firewall4"
      "fstools"
      "kmod-ath9k"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nft-offload"
      "kmod-usb2"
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
      "ustp"
      "wpad-basic-mbedtls"
    ];
    kmods_target = "6.18.68-1-251e3705d9b6585ac74f284508a1bc7b";
    profiles = {
      aerohive_br200-wp = {
        device_packages = [
          "kmod-dsa-qca8k"
          "kmod-crypto-hw-talitos"
        ];
      };
      enterasys_ws-ap3715i = {
        device_packages = [
          "kmod-phy-at803x"
          "kmod-crypto-hw-caam"
        ];
      };
      sophos_red-15w-rev1 = {
        device_packages = [
          "kmod-phy-realtek"
          "kmod-crypto-hw-caam"
        ];
      };
      tplink_tl-wdr4900-v1 = {
        device_packages = [
          "kmod-usb-ledtrig-usbport"
          "kmod-dsa-qca8k"
          "kmod-crypto-aes-ppc-spe"
        ];
      };
      watchguard_firebox-t10 = {
        device_packages = [
          "kmod-rtc-s35390a"
          "kmod-eeprom-at24"
          "kmod-phy-at803x"
          "kmod-crypto-hw-caam"
        ];
      };
      watchguard_firebox-t15 = {
        device_packages = [
          "kmod-rtc-s35390a"
          "kmod-eeprom-at24"
          "kmod-phy-at803x"
          "kmod-crypto-hw-caam"
        ];
      };
      watchguard_firebox-t30 = {
        device_packages = [
          "ath10k-firmware-qca988x-ct"
          "block-mount"
          "e2fsprogs"
          "kmod-ath10k-ct"
          "kmod-dsa-mv88e6xxx"
          "kmod-fs-ext4"
          "kmod-loop"
          "kmod-rtc-s35390a"
          "kmod-usb-storage"
          "kmod-crypto-hw-talitos"
        ];
      };
    };
  };
  kmods."6.18.68-1-251e3705d9b6585ac74f284508a1bc7b" = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/kmods/6.18.68-1-251e3705d9b6585ac74f284508a1bc7b/";
    sourceInfo = {
      hash = "sha256-iQ6IhHM53Eei9GRANhgcvXXtrfifAVRXZrTejz62esM=";
      name = "kmods-mpc85xx_p1010-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/kmods/6.18.68-1-251e3705d9b6585ac74f284508a1bc7b/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/packages/";
    sourceInfo = {
      hash = "sha256-EBF98+ZB53pSLRtkaXUNhr1s7MNFs8wg8hP5oFnJYTc=";
      name = "mpc85xx_p1010-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "powerpc_8548";
  feeds = import ./../../../packages/powerpc_8548.nix;
}
