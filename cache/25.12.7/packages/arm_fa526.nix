# 25.12.7 package feeds for arm_fa526
{
  sha256sums = {
    hash = "sha256-F20Qg3a7OhfbLGIvd718F07bmIwv3KbCEw+jovneULQ=";
    name = "arm_fa526-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/base/";
    sourceInfo = {
      hash = "sha256-iY6qNgK8WzM/lWUAjXCLHeExk6Hk5rk7qJKUIpvvOFM=";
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
      hash = "sha256-GZMSUTJGHOm65YRCBpQO2TYyn2hIoOAdHbFPl8KkcVg=";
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
      hash = "sha256-Vw98oGAXhC0d2HUCt00vx62B7KeKzHeRI8xZAbMJ9YM=";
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
      hash = "sha256-BZAMa75I++vLHrR2+GN0Ve341EkCM7x4Ky2WzYDPuiw=";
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
      hash = "sha256-/M6S197SLtBaTPKz4K0xSQ2Guc+YWyI252BUSqr3le4=";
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
