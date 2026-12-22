# 25.12.7 package feeds for armeb_xscale
{
  sha256sums = {
    hash = "sha256-o4fA82Gaeyfj9VN/NSEok5/l5juFviXlCP/HdghbehI=";
    name = "armeb_xscale-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/base/";
    sourceInfo = {
      hash = "sha256-FiF1W5V2YwuQ3v6ZVZLEhpwPeibX0Xc7WrztErnwIks=";
      name = "armeb_xscale-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/base/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/luci/";
    sourceInfo = {
      hash = "sha256-vG4/CybHuiEhD/EPPmtyzuVcihEpZSp0c1B/ILQF+rI=";
      name = "armeb_xscale-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/luci/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/packages/";
    sourceInfo = {
      hash = "sha256-6JiuqclxXg8TH7kiZ+TU4aOnh0hG/oPd0NCLpv88kZ4=";
      name = "armeb_xscale-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/packages/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/routing/";
    sourceInfo = {
      hash = "sha256-xnUw6G8xYlZ7nxd0a9gO9cfSvqOck0bWAhWvvB4qkJY=";
      name = "armeb_xscale-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/routing/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/telephony/";
    sourceInfo = {
      hash = "sha256-8dw8bX238zQX/493UUe/3iNPDu9+KZbg/bI6UxMeToc=";
      name = "armeb_xscale-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/telephony/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
