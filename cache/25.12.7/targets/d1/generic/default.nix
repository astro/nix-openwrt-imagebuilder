# 25.12.7 d1/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/d1/generic/";
  sha256sums = {
    hash = "sha256-LIoVORiYzIAtFO3ZKVKh4FMVwoJeQBalb3laMPuBlEE=";
    name = "d1_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/d1/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "fc22108a61f0ebb53d7e1fe6635941ac447749aef1eb6518b5abf34f21817bd6";
    filename = "openwrt-imagebuilder-25.12.7-d1-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-GualeOafG9upPH9na5XbHL+XC7UJ2aLFbBEWYx26HQg=";
    name = "d1_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/d1/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "riscv64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "985d1d0b8b5b8819553011c3b2aa9be6";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "e2fsprogs"
      "f2fsck"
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
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-985d1d0b8b5b8819553011c3b2aa9be6";
    profiles = {
      "100ask_dongshan-nezha-stu" = {
        device_packages = [ ];
      };
      allwinner_d1-nezha = {
        device_packages = [ "kmod-gpio-pcf857x" ];
      };
      sipeed_lichee-rv-dock = {
        device_packages = [
          "kmod-rtw88-8723ds"
          "wpad-basic-mbedtls"
        ];
      };
      widora_mangopi-mq-pro = {
        device_packages = [
          "kmod-rtw88-8723ds"
          "wpad-basic-mbedtls"
        ];
      };
    };
  };
  kmods."6.12.122-1-985d1d0b8b5b8819553011c3b2aa9be6" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/d1/generic/kmods/6.12.122-1-985d1d0b8b5b8819553011c3b2aa9be6/";
    sourceInfo = {
      hash = "sha256-pwyJ4jXZRDlshPR92kiJa5vlZVIBoXzEgvY0/lkhoyg=";
      name = "kmods-d1_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/d1/generic/kmods/6.12.122-1-985d1d0b8b5b8819553011c3b2aa9be6/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/d1/generic/packages/";
    sourceInfo = {
      hash = "sha256-Xm5oNfei9mtrLy+JHHn2qxbwpnDMXUMoTEPqsqbd3Xw=";
      name = "d1_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/d1/generic/packages/packages.adb";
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
