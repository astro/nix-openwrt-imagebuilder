# 25.12.7 loongarch64/generic
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/loongarch64/generic/";
  sha256sums = {
    hash = "sha256-r3g7HrUCLMCZgaExjtEFHA7/iop1CbTGtNcs7p+I7M4=";
    name = "loongarch64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/loongarch64/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "41bf56387d97d3ee7392247804b72e2214f41cc03d964294b72c066ae684fbd1";
    filename = "openwrt-imagebuilder-25.12.7-loongarch64-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-Ykgn/GAwk51wLqAZrKCBIkmOhpxWZwP5U99hN0g62wo=";
    name = "loongarch64_generic-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/loongarch64/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "loongarch64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "855d739cfb3938d53aaf236ed7c65247";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "blkid"
      "ca-bundle"
      "dnsmasq"
      "dropbear"
      "e2fsprogs"
      "firewall4"
      "fstools"
      "grub2-efi-loongarch64"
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
      "partx-utils"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-855d739cfb3938d53aaf236ed7c65247";
    profiles = {
      generic = {
        device_packages = [
          "kmod-r8169"
          "kmod-drm-amdgpu"
        ];
      };
    };
  };
  kmods."6.12.122-1-855d739cfb3938d53aaf236ed7c65247" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/loongarch64/generic/kmods/6.12.122-1-855d739cfb3938d53aaf236ed7c65247/";
    sourceInfo = {
      hash = "sha256-rDtjdP681wiEmD8kow5tH0dxheOJTixTcssVp8RCMjA=";
      name = "kmods-loongarch64_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/loongarch64/generic/kmods/6.12.122-1-855d739cfb3938d53aaf236ed7c65247/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/loongarch64/generic/packages/";
    sourceInfo = {
      hash = "sha256-bzuvWa0Gj4qYRocj93dsLvOMj0w9t6Q6aDyYhClXZIM=";
      name = "loongarch64_generic-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/loongarch64/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "loongarch64_generic";
  feeds = import ./../../../packages/loongarch64_generic.nix;
}
