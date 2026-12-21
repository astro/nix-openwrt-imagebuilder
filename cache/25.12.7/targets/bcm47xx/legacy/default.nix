# 25.12.7 bcm47xx/legacy
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/legacy/";
  sha256sums = {
    hash = "sha256-HPMlzKW3Z9lzdb0zjvYp0dcI9pREEe+yuDH6PaMdwgE=";
    name = "bcm47xx_legacy-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/legacy/sha256sums";
  };
  imagebuilder = {
    sha256 = "65e2e8f9a19f8baf03e754ef720e413a70da6ac71728a4e75dea70b13257aa76";
    filename = "openwrt-imagebuilder-25.12.7-bcm47xx-legacy.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-UV2S+uP+Z0mOSYlMX1sCYb0DAbHg49bVyCkuTj7MxYA=";
    name = "bcm47xx_legacy-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/legacy/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mipsel_mips32";
    linux_kernel = {
      release = "1";
      vermagic = "8e97062324ac873961573e81969cb286";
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
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nft-offload"
      "libc"
      "libgcc"
      "libustream-mbedtls"
      "logd"
      "mtd"
      "netifd"
      "nftables"
      "nvram"
      "odhcp6c"
      "odhcpd-ipv6only"
      "otrx"
      "ppp"
      "ppp-mod-pppoe"
      "swconfig"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
      "wpad-basic-mbedtls"
    ];
    kmods_target = "6.12.122-1-8e97062324ac873961573e81969cb286";
    profiles = {
      dlink_dwl-3150 = {
        device_packages = [ ];
      };
      standard = {
        device_packages = [ ];
      };
      standard-noloader-gz = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-8e97062324ac873961573e81969cb286" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/legacy/kmods/6.12.122-1-8e97062324ac873961573e81969cb286/";
    sourceInfo = {
      hash = "sha256-U5TK9YePaSibu4lcaSrYABOdkqCgLKsDqJeeCfNTXrw=";
      name = "kmods-bcm47xx_legacy-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/legacy/kmods/6.12.122-1-8e97062324ac873961573e81969cb286/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/legacy/packages/";
    sourceInfo = {
      hash = "sha256-LxS+1XwJBaX55OWnbBALAiZKwJI6vmoO5JU3+231iLU=";
      name = "bcm47xx_legacy-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/bcm47xx/legacy/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mipsel_mips32";
  feeds = import ./../../../packages/mipsel_mips32.nix;
}
