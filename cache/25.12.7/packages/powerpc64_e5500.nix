# 25.12.7 package feeds for powerpc64_e5500
{
  sha256sums = {
    hash = "sha256-VH2aq+OxQAMOr3+SG9qdB1xmcQAczaXFAos3dhJiQBU=";
    name = "powerpc64_e5500-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/base/";
    sourceInfo = {
      hash = "sha256-RElpzFVO638CbXQcLgtu8pncd9/uLCPwsN9Lc/DpeqQ=";
      name = "powerpc64_e5500-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/base/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/luci/";
    sourceInfo = {
      hash = "sha256-N7nYNiXd394RiUdsCtFVMZcNcXNth2LWUXfWImi0V9w=";
      name = "powerpc64_e5500-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/luci/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/packages/";
    sourceInfo = {
      hash = "sha256-huRVkoJMvLTnOZGHXaan4NnTFx/fu0ay8kCe2a3Vni4=";
      name = "powerpc64_e5500-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/packages/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/routing/";
    sourceInfo = {
      hash = "sha256-ZeCprF4CBsTt5IHUzxGLqDMbcagLcAgwTnHOrG+dq00=";
      name = "powerpc64_e5500-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/routing/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/telephony/";
    sourceInfo = {
      hash = "sha256-N8DV8ez7cSekM3MmkHOvrcoUmOzxvWgDQ7TWtXPa5qQ=";
      name = "powerpc64_e5500-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/telephony/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
