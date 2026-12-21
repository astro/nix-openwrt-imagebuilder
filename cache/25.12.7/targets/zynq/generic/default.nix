# 25.12.7 zynq/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/zynq/generic/";
  sha256sums = {
    hash = "sha256-xwChHvs3NC6xTi+f+zWQcYKCF8kMIVm9wFfN4MzeKSY=";
    name = "zynq_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/zynq/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "19344626725b32cd6f349a6d6f3c16dff553e1541ba3a1374eb205d4930e6827";
    filename = "openwrt-imagebuilder-25.12.7-zynq-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-eN/us6ud2KdV0E75VbOLOWhf0HMM2I/1eZKkKbWLHvM=";
    name = "zynq_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/zynq/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a9_neon";
    linux_kernel = {
      release = "1";
      vermagic = "40277a98885c48c56a26f4a52fbf5e81";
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
      "kmod-fs-msdos"
      "kmod-nft-offload"
      "kmod-usb-storage"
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
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-40277a98885c48c56a26f4a52fbf5e81";
    profiles = {
      avnet_zynq-zed = {
        device_packages = [ ];
      };
      digilent_zynq-zybo = {
        device_packages = [ ];
      };
      digilent_zynq-zybo-z7 = {
        device_packages = [ ];
      };
      xlnx_zynq-zc702 = {
        device_packages = [
          "kmod-can"
          "kmod-can-xilinx-can"
        ];
      };
    };
  };
  kmods."6.12.122-1-40277a98885c48c56a26f4a52fbf5e81" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/zynq/generic/kmods/6.12.122-1-40277a98885c48c56a26f4a52fbf5e81/";
    sourceInfo = {
      hash = "sha256-7CxrxzaHRPfMS0hW28nZwBUV3kbtbw+hM8PIQXVxKpE=";
      name = "kmods-zynq_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/zynq/generic/kmods/6.12.122-1-40277a98885c48c56a26f4a52fbf5e81/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/zynq/generic/packages/";
    sourceInfo = {
      hash = "sha256-tv+BMi6KBUFOb4okm2KCB3EKpxBVTWkRs/m8MS4tdnc=";
      name = "zynq_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/zynq/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a9_neon";
  feeds = import ./../../../packages/arm_cortex-a9_neon.nix;
}
