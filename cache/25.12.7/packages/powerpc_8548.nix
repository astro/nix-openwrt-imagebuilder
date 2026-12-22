# 25.12.7 package feeds for powerpc_8548
{
  sha256sums = {
    hash = "sha256-TOYB2dNdty2r6fuogeyILLf7564DcYKlQdaySx11c2c=";
    name = "powerpc_8548-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/base/";
    sourceInfo = {
      hash = "sha256-dwIQorU9w/A+kHXQP4AcpXuDGaDkceXUsthYzy/2Dkg=";
      name = "powerpc_8548-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/base/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/luci/";
    sourceInfo = {
      hash = "sha256-f4ugtOcwoYjHkmMgXnLX6LZZ8PfNO9AClueCIrjLeg0=";
      name = "powerpc_8548-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/luci/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/packages/";
    sourceInfo = {
      hash = "sha256-Qm4nyrtp5v0ULheMJ/RBFnJj46XVx230w2OLnrxHgpE=";
      name = "powerpc_8548-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/packages/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/routing/";
    sourceInfo = {
      hash = "sha256-zRzyS3EhWptdytJmDzHAR3DH5dLbxdwLKwTIf/NxTyg=";
      name = "powerpc_8548-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/routing/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/telephony/";
    sourceInfo = {
      hash = "sha256-h+2ylsf43JW7BgEcjwHl207DEO+9TgS1ak73y4Sv390=";
      name = "powerpc_8548-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/telephony/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
