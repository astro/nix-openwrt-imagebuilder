# snapshot exynos/cortexa9
{
  baseUrl = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/";
  sha256sums = {
    hash = "sha256-0nlnfA/xDmpUcqhdMMd5lXWsWKygtF2UkStmVCuABi4=";
    name = "exynos_cortexa9-sha256sums";
    url = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/sha256sums";
  };
  imagebuilder = {
    sha256 = "0a46f756a4412bfe3a282e7cf4abfd15719aadbc77435a4c2e048735ebe7636e";
    filename = "openwrt-imagebuilder-exynos-cortexa9.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-/f9p7ribf1TSBbApl+8nkkUpzvPw+Nz65jA/1SWsQFo=";
    name = "exynos_cortexa9-profiles.json";
    url = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a9_neon";
    linux_kernel = {
      release = "1";
      vermagic = "b15b68dbf11849599ba4f79f8490cc2e";
      version = "6.18.68";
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
      "ustp"
    ];
    kmods_target = "6.18.68-1-b15b68dbf11849599ba4f79f8490cc2e";
    profiles = {
      hardkernel_odroid-u2 = {
        device_packages = [
          "kmod-hwmon-pwmfan"
          "kmod-usb-storage"
        ];
      };
      hardkernel_odroid-u3 = {
        device_packages = [
          "kmod-hwmon-pwmfan"
          "kmod-usb-storage"
          "kmod-gpio-button-hotplug"
        ];
      };
      hardkernel_odroid-x2 = {
        device_packages = [
          "kmod-hwmon-pwmfan"
          "kmod-usb-storage"
          "kmod-gpio-button-hotplug"
        ];
      };
    };
  };
  kmods."6.18.68-1-b15b68dbf11849599ba4f79f8490cc2e" = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/kmods/6.18.68-1-b15b68dbf11849599ba4f79f8490cc2e/";
    sourceInfo = {
      hash = "sha256-sutFht3/YN6Yk5Y7J3sX94AAsmf8iQLNI9DsysdVqdQ=";
      name = "kmods-exynos_cortexa9-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/kmods/6.18.68-1-b15b68dbf11849599ba4f79f8490cc2e/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/packages/";
    sourceInfo = {
      hash = "sha256-77bXz6dg8nwG/y1qooGZ7YYosR8hi+tACVIetWbqA5Y=";
      name = "exynos_cortexa9-packages.adb";
      url = "https://downloads.openwrt.org/snapshots/targets/exynos/cortexa9/packages/packages.adb";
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
