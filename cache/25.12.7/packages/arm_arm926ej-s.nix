# 25.12.7 package feeds for arm_arm926ej-s
{
  sha256sums = {
    hash = "sha256-SpcmtXlZWwh9hv3s6uiKC60elKpAXgG3KAwOfQGzTdw=";
    name = "arm_arm926ej-s-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/base/";
    sourceInfo = {
      hash = "sha256-YlfdufdK27dchTx/Mo6uUtlooeofwJWo3hNrY4OZgdw=";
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
      hash = "sha256-oA7obttQq1qTri3ZKtDFfWcdDJQ0BcSpU7GNOO6qKpE=";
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
      hash = "sha256-cM+ltV2LXfU69Xsdg5yE57u0ITNNBh3D/VaixJ1LfhQ=";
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
      hash = "sha256-bUrVsMRLwPdKfi27IKCgKd5+RR+18WpSL4MJM8dporU=";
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
      hash = "sha256-QczjtxO/QjjslNE58uUaw0mFgIRUf5LF+6746LqNWzo=";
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
