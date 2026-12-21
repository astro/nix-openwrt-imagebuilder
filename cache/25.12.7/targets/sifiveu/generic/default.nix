# 25.12.7 sifiveu/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/sifiveu/generic/";
  sha256sums = {
    hash = "sha256-psTL1UNHjGCqMFdc5fe2rK/ok0/J/jHvEVczWU9pRCE=";
    name = "sifiveu_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/sifiveu/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "6215591f5b7283ead3a763c111cb7e76204d87dc0b172c01e2877f5bfe17f352";
    filename = "openwrt-imagebuilder-25.12.7-sifiveu-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-a+D1GBpPEcHdFEXN/tLRYEC8V+iEZW6KSdnurKQauLE=";
    name = "sifiveu_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/sifiveu/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "riscv64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "246c04a68a303c4f621fd5f00487f47d";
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
      "kmod-nft-offload"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-246c04a68a303c4f621fd5f00487f47d";
    profiles = {
      sifive_unleashed = {
        device_packages = [ ];
      };
      sifive_unmatched = {
        device_packages = [
          "kmod-eeprom-at24"
          "kmod-hwmon-lm90"
        ];
      };
    };
  };
  kmods."6.12.122-1-246c04a68a303c4f621fd5f00487f47d" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/sifiveu/generic/kmods/6.12.122-1-246c04a68a303c4f621fd5f00487f47d/";
    sourceInfo = {
      hash = "sha256-sA5W0Mi/y5OnHQMoMCWCv65zyIBqFYat+OJ9Qf+nJY4=";
      name = "kmods-sifiveu_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/sifiveu/generic/kmods/6.12.122-1-246c04a68a303c4f621fd5f00487f47d/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/sifiveu/generic/packages/";
    sourceInfo = {
      hash = "sha256-yPUegXQ/8Bdk//BvqL5DeAFzrA5K/jvjQjN7Dl+V1bM=";
      name = "sifiveu_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/sifiveu/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "riscv64_generic";
  feeds = import ./../../../packages/riscv64_generic.nix;
}
