# 25.12.7 package feeds for arm_arm926ej-s
{
  sha256sums = {
    hash = "sha256-LMd2wqOP17LQrxHn57ewK0CZ84Yg13kFR8xqwXtLan8=";
    name = "arm_arm926ej-s-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/base/";
    sourceInfo = {
      hash = "sha256-9OZOP0e5565J3wQKmIosqWED3RN/1/LCtcpvoiICYoo=";
      name = "arm_arm926ej-s-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/base/packages.adb";
    };
    packages =
      let
        p = ./arm_arm926ej-s/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/luci/";
    sourceInfo = {
      hash = "sha256-2IvN+t4bqCaGpJkhEYzrpnAVBFDOdrCJ3VY7UZpU/Eo=";
      name = "arm_arm926ej-s-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/luci/packages.adb";
    };
    packages =
      let
        p = ./arm_arm926ej-s/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/packages/";
    sourceInfo = {
      hash = "sha256-TyW47LN/KKxzYd6XM9T0hWIhosKA1B04S6k/PzjvEgw=";
      name = "arm_arm926ej-s-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/packages/packages.adb";
    };
    packages =
      let
        p = ./arm_arm926ej-s/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/routing/";
    sourceInfo = {
      hash = "sha256-6jr0yfYPHiCn7AZZ5ec/HtH45SvMwwgVsnSwGPj3low=";
      name = "arm_arm926ej-s-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/routing/packages.adb";
    };
    packages =
      let
        p = ./arm_arm926ej-s/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/telephony/";
    sourceInfo = {
      hash = "sha256-PTYCqXNuwonm2NfKILXIAMQLQEGBynU/+r4p+eYxgeU=";
      name = "arm_arm926ej-s-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/telephony/packages.adb";
    };
    packages =
      let
        p = ./arm_arm926ej-s/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
