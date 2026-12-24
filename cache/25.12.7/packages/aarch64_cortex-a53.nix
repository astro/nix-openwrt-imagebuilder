# 25.12.7 package feeds for aarch64_cortex-a53
{
  sha256sums = {
    hash = "sha256-PYrUpVZHT/HdT0sDztwMOsyFBNutx32gdjAetx8aMwM=";
    name = "aarch64_cortex-a53-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a53/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a53/base/";
    sourceInfo = {
      hash = "sha256-B/UE3PKoO2W59cUZL253a0rDGn0OlQ4OZPfhVd0/bgo=";
      name = "aarch64_cortex-a53-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a53/base/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a53/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a53/luci/";
    sourceInfo = {
      hash = "sha256-KDoGeLKT1e7ULIBgWg4AhoOvGfGUoAOBUmz8MLvcOQQ=";
      name = "aarch64_cortex-a53-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a53/luci/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a53/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a53/packages/";
    sourceInfo = {
      hash = "sha256-Nc53NWZwvKqlF3fNDh94xTVWOdFPcp2RoqakyoIhcOE=";
      name = "aarch64_cortex-a53-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a53/packages/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a53/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a53/routing/";
    sourceInfo = {
      hash = "sha256-xgdoiraPR8z1ygMY9+WQtfyLB/tLrtVZKLa5XJEml6w=";
      name = "aarch64_cortex-a53-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a53/routing/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a53/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a53/telephony/";
    sourceInfo = {
      hash = "sha256-klYHY+1BUZ4tMXupowk5+VPX/F2ysV55KNgMb1x1LvY=";
      name = "aarch64_cortex-a53-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a53/telephony/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a53/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
