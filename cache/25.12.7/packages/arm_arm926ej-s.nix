# 25.12.7 package feeds for arm_arm926ej-s
{
  sha256sums = {
    hash = "sha256-F6npMCFFWNBe1SQp7CxMz6QrU9Bo7Qh8KoBXQ5j4JLE=";
    name = "arm_arm926ej-s-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/base/";
    sourceInfo = {
      hash = "sha256-3W33AmdPqvYo3ltHiTGIqSe4KkiDg1u8k+z4xikXw34=";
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
      hash = "sha256-WixdQ3xBmAChJ1xxb1UrvnXlQny+XqO/fV73XLmi7Pk=";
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
      hash = "sha256-VH3cqThreHrMxRtI/pbv8WvYUbMFl2ViYbF+Pm4bE/0=";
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
      hash = "sha256-0KPgtTQvNzR+xfFp6KXRbCJmeEYyoYLZQ9bSP96DJ9E=";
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
      hash = "sha256-BZjepzI864XsgytX5yQiF7bYv63In8aOjqSW3uJs0C8=";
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
