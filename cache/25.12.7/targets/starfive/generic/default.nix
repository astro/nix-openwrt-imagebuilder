# 25.12.7 starfive/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/starfive/generic/";
  sha256sums = {
    hash = "sha256-/xskkKHZq7oSSAN71Wwy8HTaG0GSHLW50sbuv/BnWhI=";
    name = "starfive_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/starfive/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "11749dfe6f4d0c03e786aa9960f8328decd32bf4cf8306f1d22ef8ee65a1c0e2";
    filename = "openwrt-imagebuilder-25.12.7-starfive-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-ovUAIE9VPHHj3unXWD1jQs5R+dh7qfc2r6bvVkKG9uc=";
    name = "starfive_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/starfive/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "riscv64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "a2215560625f5f2a89050f5e3bafb33e";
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
    kmods_target = "6.12.122-1-a2215560625f5f2a89050f5e3bafb33e";
    profiles = {
      beaglev-starlight = {
        device_packages = [ ];
      };
      visionfive-v1 = {
        device_packages = [
          "kmod-eeprom-at24"
          "kmod-brcmfmac"
          "cypress-firmware-43430-sdio"
          "wpad-basic-mbedtls"
        ];
      };
      "visionfive2-v1.2a" = {
        device_packages = [ "kmod-eeprom-at24" ];
      };
      "visionfive2-v1.3b" = {
        device_packages = [ "kmod-eeprom-at24" ];
      };
    };
  };
  kmods."6.12.122-1-a2215560625f5f2a89050f5e3bafb33e" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/starfive/generic/kmods/6.12.122-1-a2215560625f5f2a89050f5e3bafb33e/";
    sourceInfo = {
      hash = "sha256-CmVFSnLEfOCsik2spn7XlXHNR77W8ra9xbtHqD5NaQw=";
      name = "kmods-starfive_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/starfive/generic/kmods/6.12.122-1-a2215560625f5f2a89050f5e3bafb33e/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/starfive/generic/packages/";
    sourceInfo = {
      hash = "sha256-7dPqJ8gA3mOHk5SdtYRi/ZUTNJyhkvMc8Udv3fZMLiY=";
      name = "starfive_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/starfive/generic/packages/packages.adb";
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
