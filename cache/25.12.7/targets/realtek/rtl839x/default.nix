# 25.12.7 realtek/rtl839x
{
  baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl839x/";
  sha256sums = {
    hash = "sha256-x2LW8KGF66BTv1H4MARccfQx8+JbDZqQ9zUhZiBG0AM=";
    name = "realtek_rtl839x-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl839x/sha256sums";
  };
  imagebuilder = {
    sha256 = "40b3499068395ba818f3f624b19c20789f4029298280d246a34abca854e374e7";
    filename = "openwrt-imagebuilder-25.12.7-realtek-rtl839x.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-j9bNYt33RGtARJuFge2xhAokkp/aBsMx0jf3tMKlJWU=";
    name = "realtek_rtl839x-profiles.json";
    url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl839x/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_24kc";
    linux_kernel = {
      release = "1";
      vermagic = "122bf3f23d850b055d0054bb6f5bd1fb";
      version = "6.12.122";
    };
    default_packages = [
      "apk-mbedtls"
      "base-files"
      "ca-bundle"
      "dropbear"
      "ethtool"
      "firewall4"
      "fstools"
      "kmod-gpio-button-hotplug"
      "libc"
      "libgcc"
      "libustream-mbedtls"
      "logd"
      "mtd"
      "netifd"
      "odhcp6c"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-122bf3f23d850b055d0054bb6f5bd1fb";
    profiles = {
      d-link_dgs-1210-52 = {
        device_packages = [ ];
      };
      hpe_1920-48g = {
        device_packages = [ ];
      };
      hpe_1920-48g-poe = {
        device_packages = [
          "realtek-poe"
          "kmod-hwmon-gpiofan"
        ];
      };
      netgear_gs750e = {
        device_packages = [ ];
      };
      panasonic_m48eg-pn28480k = {
        device_packages = [
          "kmod-hwmon-gpiofan"
          "kmod-hwmon-lm75"
          "kmod-i2c-mux-pca954x"
          "kmod-thermal"
        ];
      };
      tplink_sg2452p-v4 = {
        device_packages = [
          "kmod-hwmon-gpiofan"
          "kmod-hwmon-tps23861"
        ];
      };
      zyxel_gs1900-48-a1 = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-122bf3f23d850b055d0054bb6f5bd1fb" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl839x/kmods/6.12.122-1-122bf3f23d850b055d0054bb6f5bd1fb/";
    sourceInfo = {
      hash = "sha256-ji0tjoFiY5C/t5FJD4Ws70+feksMQqkPQhX/afEuqK0=";
      name = "kmods-realtek_rtl839x-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl839x/kmods/6.12.122-1-122bf3f23d850b055d0054bb6f5bd1fb/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl839x/packages/";
    sourceInfo = {
      hash = "sha256-0eZ2LY7aIOGCbBFNYF92Y99rGCUhFxPyX1vlZZC5T8M=";
      name = "realtek_rtl839x-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/targets/realtek/rtl839x/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mips_24kc";
  feeds = import ./../../../packages/mips_24kc.nix;
}
