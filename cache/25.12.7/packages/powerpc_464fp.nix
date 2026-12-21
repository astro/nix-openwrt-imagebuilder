# 25.12.7 package feeds for powerpc_464fp
{
  sha256sums = {
    hash = "sha256-S1YYacl/7yepgy4DyXG9dZATn35mYI/ON0KvBDzE+Qo=";
    name = "powerpc_464fp-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/base/";
    sourceInfo = {
      hash = "sha256-b93yFJR/ml2fZ3agTnuTMyKHmaxlSZnLdEqb/LCXjS4=";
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
      hash = "sha256-NvoXKnipddnfN1TCRdDeNeSDqljic58rFxR6eJWmceo=";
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
      hash = "sha256-27R3v/BWSRVcFtD9jU3qMJFit6x/DJ60TM3gsQx5NrY=";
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
      hash = "sha256-wtsdmlJVhXNmFCJxiccndnqUaNRHjxidX63l5c4NPlQ=";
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
      hash = "sha256-SJc5s//29vxUbSYAm1Lq4utic4AMOXTsCe983Eg9NxM=";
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
