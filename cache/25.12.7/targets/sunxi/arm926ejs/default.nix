# 25.12.7 sunxi/arm926ejs
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/arm926ejs/";
  sha256sums = {
    hash = "sha256-hCp4YmdTu9vR2OemJ0JOiHyj3YW2kdIEsc9vFUPRqt8=";
    name = "sunxi_arm926ejs-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/arm926ejs/sha256sums";
  };
  imagebuilder = {
    sha256 = "4cda8aba0730a9e505659c452c333f32ea7941dd1ce9aaec301835f41e9d641e";
    filename = "openwrt-imagebuilder-25.12.7-sunxi-arm926ejs.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-TAJQDeY5bk2CNiOxoNvhUNDgeShGf17Rf2RfQJguIrs=";
    name = "sunxi_arm926ejs-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/arm926ejs/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_arm926ej-s";
    linux_kernel = {
      release = "1";
      vermagic = "ffc636a429f3735b8585eee03b1ad1ff";
      version = "6.12.122";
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
      "kmod-nft-offload"
      "libc"
      "libgcc"
      "libustream-mbedtls"
      "logd"
      "mkf2fs"
      "mtd"
      "netifd"
      "nftables"
      "odhcp6c"
      "odhcpd-ipv6only"
      "partx-utils"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-ffc636a429f3735b8585eee03b1ad1ff";
    profiles = {
      licheepi_licheepi-nano = {
        device_packages = [ "kmod-rtc-sunxi" ];
      };
      "sourceparts_popstick-v1.1" = {
        device_packages = [ "kmod-rtc-sunxi" ];
      };
    };
  };
  kmods."6.12.122-1-ffc636a429f3735b8585eee03b1ad1ff" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/arm926ejs/kmods/6.12.122-1-ffc636a429f3735b8585eee03b1ad1ff/";
    sourceInfo = {
      hash = "sha256-/yw3aphYHYkpWZq/5aGgJWBcJQdXilIY0zVIfdvi420=";
      name = "kmods-sunxi_arm926ejs-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/arm926ejs/kmods/6.12.122-1-ffc636a429f3735b8585eee03b1ad1ff/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/arm926ejs/packages/";
    sourceInfo = {
      hash = "sha256-0kxQ1DARqZM7ToAOhKEDZiKWYRJdrEYqtZi6TtqeeqA=";
      name = "sunxi_arm926ejs-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/sunxi/arm926ejs/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_arm926ej-s";
  feeds = import ./../../../packages/arm_arm926ej-s.nix;
}
