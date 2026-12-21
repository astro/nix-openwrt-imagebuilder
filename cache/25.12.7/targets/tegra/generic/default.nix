# 25.12.7 tegra/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/tegra/generic/";
  sha256sums = {
    hash = "sha256-NnvwDywYgLsLXkdhmtdsqV1KIgmbaregNJaunJ9ssKk=";
    name = "tegra_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/tegra/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "526a39e474e05f6f7cf5082ad63af3809d92b7471fbc998a5dea99364e105e12";
    filename = "openwrt-imagebuilder-25.12.7-tegra-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-vMARdek7/IHF5jhR++EAbhWJ+35NC9vG5MRFbuHGzB0=";
    name = "tegra_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/tegra/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a9_vfpv3-d16";
    linux_kernel = {
      release = "1";
      vermagic = "0a25903504969f6f5b9d62864b66d5f5";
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-0a25903504969f6f5b9d62864b66d5f5";
    profiles = {
      compulab_trimslice = {
        device_packages = [
          "kmod-leds-gpio"
          "kmod-r8169"
          "kmod-rt2800-usb"
          "kmod-rtc-em3027"
          "kmod-usb-hid"
          "kmod-usb-storage"
          "wpad-basic-mbedtls"
        ];
      };
    };
  };
  kmods."6.12.122-1-0a25903504969f6f5b9d62864b66d5f5" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/tegra/generic/kmods/6.12.122-1-0a25903504969f6f5b9d62864b66d5f5/";
    sourceInfo = {
      hash = "sha256-tDHc3DbKlkb99JBauRaJLGoxe09bhaZoEHGD0YHr3d0=";
      name = "kmods-tegra_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/tegra/generic/kmods/6.12.122-1-0a25903504969f6f5b9d62864b66d5f5/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/tegra/generic/packages/";
    sourceInfo = {
      hash = "sha256-lEVGIiXtoZQC3+WzHiSnACeZvERAEEG+vFx0PoUH+vc=";
      name = "tegra_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/tegra/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a9_vfpv3-d16";
  feeds = import ./../../../packages/arm_cortex-a9_vfpv3-d16.nix;
}
