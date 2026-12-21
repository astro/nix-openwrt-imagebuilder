# 25.12.7 package feeds for arm_fa526
{
  sha256sums = {
    hash = "sha256-JrDBNT3r6NYag2dwTa7t87Hhu65Tfs9U2hYwVdUKWT0=";
    name = "arm_fa526-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/base/";
    sourceInfo = {
      hash = "sha256-IA4UuYB3ckKcYKWjXeX8QoypiQWBpt0ncTVUOE9GppY=";
      name = "arm_fa526-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/base/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/luci/";
    sourceInfo = {
      hash = "sha256-eAv5HceNE1aPMT/t1BWxseu8ENrdlgvmJu8MlqJxUIY=";
      name = "arm_fa526-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/luci/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/packages/";
    sourceInfo = {
      hash = "sha256-6RDLh1WMEsT4TLrF2JiUYRHk3fESP4qwNJmZj3SZinI=";
      name = "arm_fa526-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/packages/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/routing/";
    sourceInfo = {
      hash = "sha256-v/WPBWVZQuo+aldRlAc/t4Zc/+YbsccksZUw0lKkW6Y=";
      name = "arm_fa526-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/routing/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/telephony/";
    sourceInfo = {
      hash = "sha256-7NfE+LHBuOWeLSE5gzThU0mqSk1i2D2THpDa4idFvPY=";
      name = "arm_fa526-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/telephony/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
