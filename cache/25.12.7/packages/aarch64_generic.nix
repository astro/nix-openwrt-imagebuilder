# 25.12.7 package feeds for aarch64_generic
{
  sha256sums = {
    hash = "sha256-IRHw+1aLM/dzfc2+cwVxV5Xs2Qy3UZSN8C+PgRg2zsA=";
    name = "aarch64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/base/";
    sourceInfo = {
      hash = "sha256-1c8W6PcbpMF6FjM0PPgcrMHVB/zfRpisXrhNsl8wIbQ=";
      name = "aarch64_generic-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/base/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/luci/";
    sourceInfo = {
      hash = "sha256-OZi1LAjGWT6frdlnGxzZjnuQhaC3Hv10FlkOBfjlgok=";
      name = "aarch64_generic-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/luci/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/packages/";
    sourceInfo = {
      hash = "sha256-7sERiYUiW13zQssxrWGBMJz7V60gxFrjKuVB5UuWGu8=";
      name = "aarch64_generic-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/packages/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/routing/";
    sourceInfo = {
      hash = "sha256-GadyCjQ/BTbUJJy8rrqU9iLbgPbWEreIfxN8yZvsUP8=";
      name = "aarch64_generic-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/routing/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/telephony/";
    sourceInfo = {
      hash = "sha256-3BZgDaDakWYGEny8+5X2wDJiXxx7sGvdf9/SmgdQpMM=";
      name = "aarch64_generic-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/telephony/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
