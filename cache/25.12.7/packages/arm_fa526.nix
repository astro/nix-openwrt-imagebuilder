# 25.12.7 package feeds for arm_fa526
{
  sha256sums = {
    hash = "sha256-Y3PZ5nszW6AvIlgMo/AHqqEdmlM8bHyWCov9N2ziQr0=";
    name = "arm_fa526-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/base/";
    sourceInfo = {
      hash = "sha256-diDnUZBfmhhINxQTHsqsAsLVLjW80WBh6YSXy6B53LA=";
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
      hash = "sha256-XpduWhYqhZEYZ1tA95ejw2sgUZYTwKbS04GKx4KGmB8=";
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
      hash = "sha256-oxT1ma/ffkbUDke54Xsys+eHapEf510MHJEsAL+DRTw=";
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
      hash = "sha256-H+wMpc8x5cU/goQF23bwO4/J5iTCrQqec7FJmeYoO3g=";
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
      hash = "sha256-2RcJFzz25GAoesiIWq4fVXrg0JAG5wMD9ciYdL9Xbo0=";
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
