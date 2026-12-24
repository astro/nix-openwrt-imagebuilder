# 25.12.7 package feeds for mips_mips32
{
  sha256sums = {
    hash = "sha256-TdJU5C1Rb5qF85V/p6+HMXrr1TRgWD5dWAY80Ub5v0s=";
    name = "mips_mips32-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/base/";
    sourceInfo = {
      hash = "sha256-y69RDFChnuuo/MFWKY/i2jYiH6Qftm0rZ06PMx1faIc=";
      name = "mips_mips32-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/base/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/luci/";
    sourceInfo = {
      hash = "sha256-Z5QpgyYLpSORHrt3sRkzZJTgrEnSOmQiMQC6rvs3iJU=";
      name = "mips_mips32-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/luci/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/packages/";
    sourceInfo = {
      hash = "sha256-SUrriTzJkY8IhRVTZ0quVI4RT1GP9O2l3nMV3wNrWRE=";
      name = "mips_mips32-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/packages/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/routing/";
    sourceInfo = {
      hash = "sha256-WYplvP7ID7FXRwORu6y4xCguFCqMumGk9moTRBNH+qg=";
      name = "mips_mips32-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/routing/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/telephony/";
    sourceInfo = {
      hash = "sha256-gMJpih9sjw/KA3Si75FIRtFEMLY5UBZTD0BOKIIZ7Sc=";
      name = "mips_mips32-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/telephony/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
