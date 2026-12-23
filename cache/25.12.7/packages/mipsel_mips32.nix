# 25.12.7 package feeds for mipsel_mips32
{
  sha256sums = {
    hash = "sha256-b33DLbh3snWPQuR43w/iai3CP/DPzQP2+9V5NHgp/dY=";
    name = "mipsel_mips32-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/base/";
    sourceInfo = {
      hash = "sha256-ohxukK6/epn/WvVcvGmIa/dk2QewgLuog+81QMM2pfA=";
      name = "mipsel_mips32-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/base/packages.adb";
    };
    packages =
      let
        p = ./mipsel_mips32/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/luci/";
    sourceInfo = {
      hash = "sha256-bJFnCdHxn+HWKBeFr2/wpYgFpy3WVdTEItcrMxwnLNI=";
      name = "mipsel_mips32-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/luci/packages.adb";
    };
    packages =
      let
        p = ./mipsel_mips32/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/packages/";
    sourceInfo = {
      hash = "sha256-1TigTWZ4CX+9O8Sl60oNpk/WfSKnjGaScMdAnLwGuNg=";
      name = "mipsel_mips32-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/packages/packages.adb";
    };
    packages =
      let
        p = ./mipsel_mips32/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/routing/";
    sourceInfo = {
      hash = "sha256-TPiKVzS8Pf7J1efy86oaqsbReketJ3LUzCvOYPULiow=";
      name = "mipsel_mips32-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/routing/packages.adb";
    };
    packages =
      let
        p = ./mipsel_mips32/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/telephony/";
    sourceInfo = {
      hash = "sha256-XUBnzttv1lbp6FCcwyIXFyXdGDYUsaAtPXCKL+oUGjI=";
      name = "mipsel_mips32-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/telephony/packages.adb";
    };
    packages =
      let
        p = ./mipsel_mips32/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
