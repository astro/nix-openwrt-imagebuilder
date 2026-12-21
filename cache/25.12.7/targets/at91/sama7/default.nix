# 25.12.7 at91/sama7
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama7/";
  sha256sums = {
    hash = "sha256-xucSArWAf1nAcFEDLdMmOLZUfuRh+9jCCBxfgslFw10=";
    name = "at91_sama7-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama7/sha256sums";
  };
  imagebuilder = {
    sha256 = "6f4cd989a9f4c16715c4a8508ae3820b30b567adc3b17ff3fc26366338c9c02d";
    filename = "openwrt-imagebuilder-25.12.7-at91-sama7.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-wRPnePGiFwKhnlroYsQtrsDNC2kb3s90A+RVcx/K5YQ=";
    name = "at91_sama7-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama7/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "8749a3c4966890a8cbf5f35974252f15";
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
    kmods_target = "6.12.122-1-8749a3c4966890a8cbf5f35974252f15";
    profiles = {
      microchip_sama7g5-ek = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-8749a3c4966890a8cbf5f35974252f15" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama7/kmods/6.12.122-1-8749a3c4966890a8cbf5f35974252f15/";
    sourceInfo = {
      hash = "sha256-R7SJZWjM8Jk71eOiw+IjIV34vworPePjbX9VDq6Wels=";
      name = "kmods-at91_sama7-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama7/kmods/6.12.122-1-8749a3c4966890a8cbf5f35974252f15/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama7/packages/";
    sourceInfo = {
      hash = "sha256-cA++AJVyLK8jCzsRBcn95rHZwlmRli6wUONEFN7Udyc=";
      name = "at91_sama7-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama7/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a7_vfpv4";
  feeds = import ./../../../packages/arm_cortex-a7_vfpv4.nix;
}
