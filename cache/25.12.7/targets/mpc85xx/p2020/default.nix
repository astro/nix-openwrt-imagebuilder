# 25.12.7 mpc85xx/p2020
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p2020/";
  sha256sums = {
    hash = "sha256-/aHwnPRpFuKLbGRybt2YN8IRUTN4f3vQ35whpVOFXdk=";
    name = "mpc85xx_p2020-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p2020/sha256sums";
  };
  imagebuilder = {
    sha256 = "4fe9de5a137291fd4cb0ccff1b74c94b74e9d80fdeefe10feeb2014a43d0e57f";
    filename = "openwrt-imagebuilder-25.12.7-mpc85xx-p2020.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-yq28wHGxzqocl1ebhUyhuQ7BdJqcKAWCEwBZ/OljbA4=";
    name = "mpc85xx_p2020-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p2020/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_8548";
    linux_kernel = {
      release = "1";
      vermagic = "88653d27880d8db48f751fe4e1c2a369";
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
      "kmod-ath9k"
      "kmod-crypto-hw-talitos"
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
      "wpad-basic-mbedtls"
    ];
    kmods_target = "6.12.122-1-88653d27880d8db48f751fe4e1c2a369";
    profiles = {
      freescale_p2020rdb = {
        device_packages = [
          "kmod-dsa-vsc73xx-platform"
          "kmod-gpio-pca953x"
          "kmod-hwmon-lm90"
          "kmod-rtc-ds1307"
        ];
      };
      watchguard_xtm330 = {
        device_packages = [
          "kmod-dsa-mv88e6xxx"
          "kmod-hwmon-w83793"
          "kmod-rtc-rs5c372a"
        ];
      };
    };
  };
  kmods."6.12.122-1-88653d27880d8db48f751fe4e1c2a369" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p2020/kmods/6.12.122-1-88653d27880d8db48f751fe4e1c2a369/";
    sourceInfo = {
      hash = "sha256-7xcnrdO7SGrlf40L41uEU5KveX0axDEy37PgmZO4zqc=";
      name = "kmods-mpc85xx_p2020-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p2020/kmods/6.12.122-1-88653d27880d8db48f751fe4e1c2a369/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p2020/packages/";
    sourceInfo = {
      hash = "sha256-qJ0ritm3hCVEwZnMkq6k3sbLgkFqCs9xXHfi1MIh5Vw=";
      name = "mpc85xx_p2020-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/mpc85xx/p2020/packages/packages.adb";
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
