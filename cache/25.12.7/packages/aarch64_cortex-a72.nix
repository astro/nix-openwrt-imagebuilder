# 25.12.7 package feeds for aarch64_cortex-a72
{
  sha256sums = {
    hash = "sha256-AEBxcH+1gEUa1eZkx3whAegIUs5ysz/7aeP7ZK50oqE=";
    name = "aarch64_cortex-a72-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/base/";
    sourceInfo = {
      hash = "sha256-DNxlmkqTFuk7/ehlllt+FcoXuQAsflIqVTZ0pTSyIQM=";
      name = "aarch64_cortex-a72-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/base/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a72/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/luci/";
    sourceInfo = {
      hash = "sha256-MQvQiSnrA3ycwNNCmkb6Pc+cbaeBVUWtDBx8uLHPs50=";
      name = "aarch64_cortex-a72-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/luci/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a72/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/packages/";
    sourceInfo = {
      hash = "sha256-3DgDZcpf2bTbfZGGlylOQVqa0fmNUjXgRTYl/ZlHUVo=";
      name = "aarch64_cortex-a72-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/packages/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a72/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/routing/";
    sourceInfo = {
      hash = "sha256-6+b+ocWPXj0JgZ0tNqLKgw9Urg7FjSrHyZZj9M9urbM=";
      name = "aarch64_cortex-a72-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/routing/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a72/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/telephony/";
    sourceInfo = {
      hash = "sha256-20wd9KK/SF9a74O+yenQlLAzHoCA4egdIvFq+upweoI=";
      name = "aarch64_cortex-a72-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/telephony/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a72/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
