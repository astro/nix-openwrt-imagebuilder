# 25.12.7 at91/sama5
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama5/";
  sha256sums = {
    hash = "sha256-6OilcMNzXZZpu8VFDkXRaEBL8+/KOsIoyN07Y9k9EkI=";
    name = "at91_sama5-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama5/sha256sums";
  };
  imagebuilder = {
    sha256 = "d7c37ee5a4c042211c3a73cf1a0ed392103987f86b07d3df541e2c89689f8788";
    filename = "openwrt-imagebuilder-25.12.7-at91-sama5.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-vnWa3nlAMyaI5cxOh+cvXII1gT/8G9Du9s69wZXSReI=";
    name = "at91_sama5-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama5/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a5_vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "c322a18fdf16296af49a9442d66ef100";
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
      "kmod-at91-udc"
      "kmod-nft-offload"
      "kmod-usb-gadget-eth"
      "kmod-usb-ohci"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-c322a18fdf16296af49a9442d66ef100";
    profiles = {
      microchip_sama5d2-icp = {
        device_packages = [ ];
      };
      microchip_sama5d2-ptc-ek = {
        device_packages = [ ];
      };
      microchip_sama5d2-xplained = {
        device_packages = [ ];
      };
      microchip_sama5d27-som1-ek = {
        device_packages = [ ];
      };
      microchip_sama5d27-wlsom1-ek = {
        device_packages = [ ];
      };
      microchip_sama5d3-xplained = {
        device_packages = [ ];
      };
      microchip_sama5d4-xplained = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-c322a18fdf16296af49a9442d66ef100" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama5/kmods/6.12.122-1-c322a18fdf16296af49a9442d66ef100/";
    sourceInfo = {
      hash = "sha256-O9iWdvrli7jc0d0pqoWJshwnEru2QpWQYskWdngXItc=";
      name = "kmods-at91_sama5-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama5/kmods/6.12.122-1-c322a18fdf16296af49a9442d66ef100/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama5/packages/";
    sourceInfo = {
      hash = "sha256-KEHHmJDZqmCpgLeFz/tpAQTJ1gVWotXlpZB+1IJcfzc=";
      name = "at91_sama5-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/at91/sama5/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a5_vfpv4";
  feeds = import ./../../../packages/arm_cortex-a5_vfpv4.nix;
}
