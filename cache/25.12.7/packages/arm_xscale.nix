# 25.12.7 package feeds for arm_xscale
{
  sha256sums = {
    hash = "sha256-VU6oh6HLdzb+sW3+HYpuCZchzRKz2dzZ1KzgZz9fJ4I=";
    name = "arm_xscale-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_xscale/base/";
    sourceInfo = {
      hash = "sha256-xiZThITbGmzlWssVJkG1JCAdg1fHGyVpbosy3baj5P0=";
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
      hash = "sha256-q4n1ZDSfdJqmGth8ia/Ke/CrHkliu618I8GAsar2Z6w=";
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
      hash = "sha256-VJspRyA0Efn+h4BxXhlPdMa6whld3sLNq3MKi/OVnj4=";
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
      hash = "sha256-bA/JGHFmHIbpoJMUS4qof8whU6IPUhHPfi49YnUKudY=";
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
      hash = "sha256-vFFMUmx7cPMP7CGJ/KxCmkqY5XTr8LwN9mCjiC+5TQ0=";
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
