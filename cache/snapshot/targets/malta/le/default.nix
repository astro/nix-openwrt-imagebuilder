# snapshot malta/le
{
  baseUrl = "https://downloads.openwrt.org/snapshots/targets/malta/le/";
  sha256sums = {
    hash = "sha256-QeJBb87COD44E+re220ayMHFp/9sZfcQUqDM3LIqRtc=";
    name = "malta_le-sha256sums";
    url = "https://downloads.openwrt.org/snapshots/targets/malta/le/sha256sums";
  };
  imagebuilder = {
    sha256 = "9a32b20bf3dcbafb9b009c989d2b132da81a2ec01bb6a40e50ee8589ac752ff0";
    filename = "openwrt-imagebuilder-malta-le.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-z9QhESC4r2uY4lgzb8SJGKjAaLYDfVDhx/gKYwqi+bE=";
    name = "malta_le-profiles.json";
    url = "https://downloads.openwrt.org/snapshots/targets/malta/le/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mipsel_24kc";
    linux_kernel = {
      release = "1";
      vermagic = "b67603563c84a80f47dcf4b6b5255fb3";
      version = "6.18.67";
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
    kmods_target = "6.18.67-1-b67603563c84a80f47dcf4b6b5255fb3";
    profiles = {
      generic = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.18.67-1-b67603563c84a80f47dcf4b6b5255fb3" = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/malta/le/kmods/6.18.67-1-b67603563c84a80f47dcf4b6b5255fb3/";
    sourceInfo = {
      hash = "sha256-VhLaBaGfzObQSU4eQjIhRUgDUDLy1cs4CfmAsVYgn9U=";
      name = "kmods-malta_le-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/malta/le/kmods/6.18.67-1-b67603563c84a80f47dcf4b6b5255fb3/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/malta/le/packages/";
    sourceInfo = {
      hash = "sha256-e3to+pkHYKYv6Ni2OSIenAldWFdEWY5nWAomt+qGvjU=";
      name = "malta_le-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/malta/le/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mipsel_24kc";
  feeds = import ./../../../packages/mipsel_24kc.nix;
}
