# 25.12.7 x86/64
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/64/";
  sha256sums = {
    hash = "sha256-R9YvngQgfTiq3IFGeChO66Ghv1h3tvskO4hsYXE9K38=";
    name = "x86_64-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/64/sha256sums";
  };
  imagebuilder = {
    sha256 = "84464235e60b2da69131508881e353946ec9d4d9c2003cd5bad32094c69e271c";
    filename = "openwrt-imagebuilder-25.12.7-x86-64.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-XMel4ey2dVHZtytlosam+/C593bCKSCIZYRtq9Ms5WE=";
    name = "x86_64-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/64/profiles.json";
  };
  profiles.extract = {
    arch_packages = "x86_64";
    linux_kernel = {
      release = "1";
      vermagic = "4ccadfe0a10b67abfe7925d582844108";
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
      "grub2-bios-setup"
      "kmod-button-hotplug"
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
    kmods_target = "6.12.122-1-4ccadfe0a10b67abfe7925d582844108";
    profiles = {
      generic = {
        device_packages = [
          "kmod-amazon-ena"
          "kmod-amd-xgbe"
          "kmod-bnx2"
          "kmod-dwmac-intel"
          "kmod-e1000e"
          "kmod-e1000"
          "kmod-forcedeth"
          "kmod-fs-vfat"
          "kmod-igb"
          "kmod-igc"
          "kmod-ixgbe"
          "kmod-r8169"
          "kmod-tg3"
          "kmod-drm-i915"
        ];
      };
    };
  };
  kmods."6.12.122-1-4ccadfe0a10b67abfe7925d582844108" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/64/kmods/6.12.122-1-4ccadfe0a10b67abfe7925d582844108/";
    sourceInfo = {
      hash = "sha256-4rDZAEaTBpuMR/wFnlPIiNd7M27Qu4RIRsplhkeLgaI=";
      name = "kmods-x86_64-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/64/kmods/6.12.122-1-4ccadfe0a10b67abfe7925d582844108/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/64/packages/";
    sourceInfo = {
      hash = "sha256-LlPO/R4d4lFVXM/T4S9w6yBA6blUsCtt8do5ofpCvoI=";
      name = "x86_64-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/x86/64/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "x86_64";
  feeds = import ./../../../packages/x86_64.nix;
}
