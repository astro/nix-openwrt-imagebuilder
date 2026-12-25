# 25.12.7 package feeds for mips_mips32
{
  sha256sums = {
    hash = "sha256-jErZqWu8HHJ3lVhsWE/bn+oBS9jq1syIutqOUcorLso=";
    name = "mips_mips32-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/base/";
    sourceInfo = {
      hash = "sha256-2Gnk7QvGY/DYWkAzFejRjNRLO02rNjkj8Tdc83SCWe8=";
      name = "mips_mips32-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/base/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/luci/";
    sourceInfo = {
      hash = "sha256-3VkrOx5svDRnMar/k3u0guHjYhR/0X8kN9Dpy00UJUw=";
      name = "mips_mips32-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/luci/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/packages/";
    sourceInfo = {
      hash = "sha256-+xmCDsnfNzyaGN7PImYt88oFsuwzECULY+lnf6VqzWM=";
      name = "mips_mips32-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/packages/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/routing/";
    sourceInfo = {
      hash = "sha256-MD9whYwdBMbaOBnvAP3dZ/C0ZacjI8bpQ0XY0P1Wdnk=";
      name = "mips_mips32-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/routing/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/telephony/";
    sourceInfo = {
      hash = "sha256-JUbpgBs4ZuzQ9wn1tfuDnVEnXEvcb7uxPkQWrzFnlho=";
      name = "mips_mips32-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/telephony/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
