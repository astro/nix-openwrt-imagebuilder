# 25.12.7 package feeds for arm_arm926ej-s
{
  sha256sums = {
    hash = "sha256-vm40IKrcDU7HkxzuhRxg7u+cILFffxy6D+yFayEens0=";
    name = "arm_arm926ej-s-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/base/";
    sourceInfo = {
      hash = "sha256-Z4NSMR27k5g6Y7MoJaILL53+4nNwtgnFDLHSLydUf3U=";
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
      hash = "sha256-pvoJ8j0ghZvVjWvWFZds+zsHulDSakEc+XJOey8P7n0=";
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
      hash = "sha256-QFKGc6dSW3oEy8/pl10P3Ql1cJ0rQX/gaAwwu2LEWho=";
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
      hash = "sha256-wLHZTDf3JSUgSisf3ZprwZ8S+eeyC57cG/DMCVP1toE=";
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
      hash = "sha256-c6rlrkleY+NOp5p3zPoFDmkhzmRyrbjmsSmeq1Wak48=";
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
