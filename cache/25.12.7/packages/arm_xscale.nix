# 25.12.7 package feeds for arm_xscale
{
  sha256sums = {
    hash = "sha256-ANTF8D4xNIRqe1Cps+jPUSakz5uqGa6KK6fRdH7gNjs=";
    name = "arm_xscale-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/base/";
    sourceInfo = {
      hash = "sha256-6Zhc/xfwJcDfrnc/s2bWP7Lzc92jMe8hs9Q05NwUbsg=";
      name = "arm_xscale-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/base/packages.adb";
    };
    packages =
      let
        p = ./arm_xscale/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/luci/";
    sourceInfo = {
      hash = "sha256-PNJj3GFxalc72S8mzahjgFOEaxWotCdoVHSrb7qdHTg=";
      name = "arm_xscale-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/luci/packages.adb";
    };
    packages =
      let
        p = ./arm_xscale/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/packages/";
    sourceInfo = {
      hash = "sha256-0N/CVwKKm2CDto9CedRXa3sHkofUeLGPQFCCqsAG6jc=";
      name = "arm_xscale-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/packages/packages.adb";
    };
    packages =
      let
        p = ./arm_xscale/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/routing/";
    sourceInfo = {
      hash = "sha256-GZzUP2OZtX9lJD470sZIsPCohRU/TtWIKJ331RTN3aM=";
      name = "arm_xscale-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/routing/packages.adb";
    };
    packages =
      let
        p = ./arm_xscale/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/telephony/";
    sourceInfo = {
      hash = "sha256-m14HzHBlumjmQiZXDObgtNDY8gp2+BFBRM9ZMCwOwNI=";
      name = "arm_xscale-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/telephony/packages.adb";
    };
    packages =
      let
        p = ./arm_xscale/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
