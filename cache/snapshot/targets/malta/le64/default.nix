# snapshot malta/le64
{
  baseUrl = "https://downloads.openwrt.org/snapshots/targets/malta/le64/";
  sha256sums = {
    hash = "sha256-79l+R6ZiDhNHooQU5hk5H/0u9ZrPPjB+ZN/lpG6Fbyk=";
    name = "malta_le64-sha256sums";
    url = "https://downloads.openwrt.org/snapshots/targets/malta/le64/sha256sums";
  };
  imagebuilder = {
    sha256 = "0130f8607251bbd49f07e2f6a489507dde447d5f663b823f9fc6777ed9fd5f16";
    filename = "openwrt-imagebuilder-malta-le64.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-axr5x+HX99BA4XyR3gPZFq/2fHhmhr6EVXngW55p/H8=";
    name = "malta_le64-profiles.json";
    url = "https://downloads.openwrt.org/snapshots/targets/malta/le64/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips64el_mips64r2";
    linux_kernel = {
      release = "1";
      vermagic = "86e2992fe82ecfe4c40f000c9c7319fa";
      version = "6.18.66";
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
      "kmod-mac80211-hwsim"
      "kmod-nft-offload"
      "kmod-pcnet32"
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
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
      "ustp"
      "wpad-basic-mbedtls"
    ];
    kmods_target = "6.18.66-1-86e2992fe82ecfe4c40f000c9c7319fa";
    profiles = {
      generic = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.18.66-1-86e2992fe82ecfe4c40f000c9c7319fa" = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/malta/le64/kmods/6.18.66-1-86e2992fe82ecfe4c40f000c9c7319fa/";
    sourceInfo = {
      hash = "sha256-rFOzJGTHe8z6u5b5X2NnfG+JqOLvl+Svu+s7glVZpwA=";
      name = "kmods-malta_le64-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/malta/le64/kmods/6.18.66-1-86e2992fe82ecfe4c40f000c9c7319fa/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/malta/le64/packages/";
    sourceInfo = {
      hash = "sha256-f1QzIpGqJsSyjVaH6IeP1SsUe9RXNGJA6GARuTjLNvI=";
      name = "malta_le64-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/malta/le64/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mips64el_mips64r2";
  feeds = import ./../../../packages/mips64el_mips64r2.nix;
}
