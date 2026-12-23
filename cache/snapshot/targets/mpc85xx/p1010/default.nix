# snapshot mpc85xx/p1010
{
  baseUrl = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/";
  sha256sums = {
    hash = "sha256-mwp/zYpNde/K0XcqeDx6e0HhWABxMUiwX+95B+QzvhA=";
    name = "mpc85xx_p1010-sha256sums";
    url = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/sha256sums";
  };
  imagebuilder = {
    sha256 = "88e4ceaf5961dae95e9f61f2acb3f7676d21db808f917a44ea5777c6446b1465";
    filename = "openwrt-imagebuilder-mpc85xx-p1010.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-r2mfB48w+Q+wpjRqP1AZxp6o41OxeDwnfucCqED9h0Q=";
    name = "mpc85xx_p1010-profiles.json";
    url = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_8548";
    linux_kernel = {
      release = "1";
      vermagic = "be40f903b954f7325316586fd80c8e89";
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
    kmods_target = "6.18.68-1-be40f903b954f7325316586fd80c8e89";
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
  kmods."6.18.68-1-be40f903b954f7325316586fd80c8e89" = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/kmods/6.18.68-1-be40f903b954f7325316586fd80c8e89/";
    sourceInfo = {
      hash = "sha256-ta6FSkv9FsVb4jYg4HCB0/2TdVc9+/RLXnNrk/hB2Mo=";
      name = "kmods-mpc85xx_p1010-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/mpc85xx/p1010/kmods/6.18.68-1-be40f903b954f7325316586fd80c8e89/packages.adb";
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
      hash = "sha256-wIytPpBmqbXmPFhmVAZTAmuwRSjfKqZQ1asTm9Xu8FA=";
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
