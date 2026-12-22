# 25.12.7 package feeds for arm_xscale
{
  sha256sums = {
    hash = "sha256-tEr7j8ykF3ftvWGuZLuur560sA9i0Y+RV6r1FktHZrs=";
    name = "arm_xscale-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/base/";
    sourceInfo = {
      hash = "sha256-P7SwqLCyM7Gv+YQVfom9S0J03+mhMd2XzxajXVizRlQ=";
      name = "arm_xscale-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/base/packages.adb";
    };
    packages =
      let
        p = ./arm_xscale/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/luci/";
    sourceInfo = {
      hash = "sha256-lN0e9HgovU584yiaeRG4RPKeRnGYajsM31D/9owRiDk=";
      name = "arm_xscale-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/luci/packages.adb";
    };
    packages =
      let
        p = ./arm_xscale/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/packages/";
    sourceInfo = {
      hash = "sha256-jqeVq8u3i9SEOLv901L4Gpn+3HyaV9qYSGiZuiacRio=";
      name = "arm_xscale-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/packages/packages.adb";
    };
    packages =
      let
        p = ./arm_xscale/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/routing/";
    sourceInfo = {
      hash = "sha256-zxX+SmduvKu++gKEf9JoSg4BmP0y/8m8BQTqliIHyc0=";
      name = "arm_xscale-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/routing/packages.adb";
    };
    packages =
      let
        p = ./arm_xscale/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/telephony/";
    sourceInfo = {
      hash = "sha256-r8hHXjAjTC/nE/PBGRnDVLU5eiuGgsj9HsSRPf95hbc=";
      name = "arm_xscale-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/telephony/packages.adb";
    };
    packages =
      let
        p = ./arm_xscale/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
