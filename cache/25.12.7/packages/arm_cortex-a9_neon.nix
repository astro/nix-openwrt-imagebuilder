# 25.12.7 package feeds for arm_cortex-a9_neon
{
  sha256sums = {
    hash = "sha256-hFWtCl41JP3OdmJhqtxJnmYap4BdeeStv/CMrdxtpSM=";
    name = "arm_cortex-a9_neon-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/base/";
    sourceInfo = {
      hash = "sha256-3pJfaaavB29tVAQv/Obcxmau90osdZBy9HIaXUupAIM=";
      name = "arm_cortex-a9_neon-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/base/packages.adb";
    };
    packages =
      let
        p = ./arm_cortex-a9_neon/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/luci/";
    sourceInfo = {
      hash = "sha256-56bf6q1gwz/MgsIGq+grM0Eawndkh3dUy1xTWxPnLJs=";
      name = "arm_cortex-a9_neon-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/luci/packages.adb";
    };
    packages =
      let
        p = ./arm_cortex-a9_neon/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/packages/";
    sourceInfo = {
      hash = "sha256-XBQDEQkTjRDP+IxJ2IwgB5E5mjmS90e3IANMN24elIk=";
      name = "arm_cortex-a9_neon-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/packages/packages.adb";
    };
    packages =
      let
        p = ./arm_cortex-a9_neon/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/routing/";
    sourceInfo = {
      hash = "sha256-iXEV1igVZq8Gv9kHEOQDGO9//6xzvnvE7viONTpAwmo=";
      name = "arm_cortex-a9_neon-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/routing/packages.adb";
    };
    packages =
      let
        p = ./arm_cortex-a9_neon/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/telephony/";
    sourceInfo = {
      hash = "sha256-bZD2fvat/foHI8p+IkHmLACrj1Ib1CjkIKCGxi3/zhI=";
      name = "arm_cortex-a9_neon-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/telephony/packages.adb";
    };
    packages =
      let
        p = ./arm_cortex-a9_neon/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
