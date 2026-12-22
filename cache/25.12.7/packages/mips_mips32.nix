# 25.12.7 package feeds for mips_mips32
{
  sha256sums = {
    hash = "sha256-ci5ioFg0y92CO6J4eD8SMVBx2oTME7ziUULk67EHvTw=";
    name = "mips_mips32-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/base/";
    sourceInfo = {
      hash = "sha256-DZ4pwHxk2UfosZQvy6Alr5u8KNPkMwWA7+4Crv+7Qs4=";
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
      hash = "sha256-AKBEbzOY0QeevhHuqCfU2oHI7QdhuP+dXjYwAeHPwCk=";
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
      hash = "sha256-z4n9iPNUrIV6lrZ3xR9ABd1u3TrZip2hRnQgORJ3TDQ=";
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
      hash = "sha256-r1GCm9RNJag4ZTJhfI0uchDw1DjeX8s58gvFwficSEo=";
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
      hash = "sha256-BZ1cmKJr/o2Ou/3JKu3hngXCtT8Y/RLONDFAj2vmF8U=";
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
