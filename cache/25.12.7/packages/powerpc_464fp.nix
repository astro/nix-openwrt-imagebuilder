# 25.12.7 package feeds for powerpc_464fp
{
  sha256sums = {
    hash = "sha256-ull6+2B7rlKQq0OWvhPxTRqxwK7MOqvzJdpB9VtTxSY=";
    name = "powerpc_464fp-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/base/";
    sourceInfo = {
      hash = "sha256-utsuDDQBUdVLzBQW0XCnT++s+axuCXIfFp3yo3w6ybY=";
      name = "powerpc_464fp-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/base/packages.adb";
    };
    packages =
      let
        p = ./powerpc_464fp/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/luci/";
    sourceInfo = {
      hash = "sha256-1hj3zjX9k8z0IXCXM3rxWW37Q4cm+aO/asAkNE9oxxo=";
      name = "powerpc_464fp-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/luci/packages.adb";
    };
    packages =
      let
        p = ./powerpc_464fp/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/packages/";
    sourceInfo = {
      hash = "sha256-hvX+mpnjtl0JU5kFGVkQfCrCMMjssMubzxRDAfG+jas=";
      name = "powerpc_464fp-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/packages/packages.adb";
    };
    packages =
      let
        p = ./powerpc_464fp/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/routing/";
    sourceInfo = {
      hash = "sha256-QNkbFQaopkqGbBGQc/8SqkdrTSJZXCP1P4V3QtTIAiA=";
      name = "powerpc_464fp-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/routing/packages.adb";
    };
    packages =
      let
        p = ./powerpc_464fp/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/telephony/";
    sourceInfo = {
      hash = "sha256-j2HOuMEmLg3W0ItXxjiqG6W0kwfjrOUHdAPZ/DcTImc=";
      name = "powerpc_464fp-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/telephony/packages.adb";
    };
    packages =
      let
        p = ./powerpc_464fp/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
