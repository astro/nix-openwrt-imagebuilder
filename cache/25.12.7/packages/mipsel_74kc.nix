# 25.12.7 package feeds for mipsel_74kc
{
  sha256sums = {
    hash = "sha256-6zjgu4R0R/QVr2J1ndaGAZKhtS3ESE0xQJZex0PKmlk=";
    name = "mipsel_74kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/base/";
    sourceInfo = {
      hash = "sha256-TCtYpIQ/M3mrDjL6vB1FpRANO7U+8UsaRwqc3aQXUrM=";
      name = "mipsel_74kc-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/base/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/luci/";
    sourceInfo = {
      hash = "sha256-EhXvbhPLnSSppzNOABy9+5DGwxHWHHzsUTDRIiCGc+4=";
      name = "mipsel_74kc-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/luci/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/packages/";
    sourceInfo = {
      hash = "sha256-Kd5wHeegMQFwMKWa4d5q8EHJRF2m08rOzSpjtt1fxhA=";
      name = "mipsel_74kc-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/packages/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/routing/";
    sourceInfo = {
      hash = "sha256-uoo4xyvHRJ9bCQi3mPaNc4hqhz2ELvwIu9sJKodcvOE=";
      name = "mipsel_74kc-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/routing/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/telephony/";
    sourceInfo = {
      hash = "sha256-jftFbK39YsBcVjM/tKi/xxah7SpwUWKiBJfPmRv/RgA=";
      name = "mipsel_74kc-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/telephony/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
