# 25.12.7 apm821xx/sata
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/apm821xx/sata/";
  sha256sums = {
    hash = "sha256-E2XDcPF25ZM4noKFyFtjXFk52KrLaoloO5e1MDt0Zrk=";
    name = "apm821xx_sata-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/apm821xx/sata/sha256sums";
  };
  imagebuilder = {
    sha256 = "db2fce7e12b1ab2a4c112e0d5d16e5764f9910a45c758c21d7a5b31f30d56b59";
    filename = "openwrt-imagebuilder-25.12.7-apm821xx-sata.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-96qw7sukUrTT4xM06rDfHJpNn8AUPYnPGQ6dM8Drhv0=";
    name = "apm821xx_sata-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/apm821xx/sata/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_464fp";
    linux_kernel = {
      release = "1";
      vermagic = "8f9e609c63a74987c838a119036aef66";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "badblocks"
      "base-files"
      "block-mount"
      "block-mount"
      "ca-bundle"
      "dropbear"
      "e2fsprogs"
      "f2fsck"
      "fdisk"
      "fstools"
      "kmod-dm"
      "kmod-gpio-button-hotplug"
      "kmod-hw-crypto-4xx"
      "kmod-hwmon-drivetemp"
      "kmod-i2c-core"
      "kmod-leds-gpio"
      "kmod-md-mod"
      "libc"
      "libgcc"
      "libustream-mbedtls"
      "logd"
      "lsblk"
      "mdadm"
      "mkf2fs"
      "mtd"
      "netifd"
      "partx-utils"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-8f9e609c63a74987c838a119036aef66";
    profiles = {
      wd_mybooklive = {
        device_packages = [
          "kmod-usb-dwc2"
          "kmod-ata-dwc"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb-storage"
          "kmod-fs-vfat"
          "wpad-basic-mbedtls"
        ];
      };
    };
  };
  kmods."6.12.122-1-8f9e609c63a74987c838a119036aef66" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/apm821xx/sata/kmods/6.12.122-1-8f9e609c63a74987c838a119036aef66/";
    sourceInfo = {
      hash = "sha256-i5tP8uSi4GlWZ+k8Q/v387CLn7SNGJVdDBz1NnCF32o=";
      name = "kmods-apm821xx_sata-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/apm821xx/sata/kmods/6.12.122-1-8f9e609c63a74987c838a119036aef66/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/apm821xx/sata/packages/";
    sourceInfo = {
      hash = "sha256-6SYK/NPlqfW8tYKjR8tMw+IB0/0zyH1PwzuS50QwvNM=";
      name = "apm821xx_sata-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/apm821xx/sata/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "powerpc_464fp";
  feeds = import ./../../../packages/powerpc_464fp.nix;
}
