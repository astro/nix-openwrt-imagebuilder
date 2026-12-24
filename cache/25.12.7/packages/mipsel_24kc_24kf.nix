# 25.12.7 package feeds for mipsel_24kc_24kf
{
  sha256sums = {
    hash = "sha256-BXZxRDQ1vRBuVc4tewKfCY1yvP5hwFK0lhKIina9ZvU=";
    name = "mipsel_24kc_24kf-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/base/";
    sourceInfo = {
      hash = "sha256-wuWPBoV8HVFn25y9qWFYZnWYhyUzYn/D05WdO99l4Jc=";
      name = "mipsel_24kc_24kf-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/base/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc_24kf/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/luci/";
    sourceInfo = {
      hash = "sha256-6h70l6R6MpLB1C490ua4fnrIJK6pvaCCQ9z2SBVCE5I=";
      name = "mipsel_24kc_24kf-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/luci/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc_24kf/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/packages/";
    sourceInfo = {
      hash = "sha256-C6b3u6RF3s8XyaHkElfoWNAlnJfhqIuT+wojheBJzKg=";
      name = "mipsel_24kc_24kf-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/packages/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc_24kf/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/routing/";
    sourceInfo = {
      hash = "sha256-Bz+4xf39e6o3fo2lg3YtsqaJcw9FRrix88vldAtuhrw=";
      name = "mipsel_24kc_24kf-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/routing/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc_24kf/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/telephony/";
    sourceInfo = {
      hash = "sha256-976lYQhq+7vX+mN0+m8Wx8FjECkHmyG/RdtfRx9jS/A=";
      name = "mipsel_24kc_24kf-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/telephony/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc_24kf/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
