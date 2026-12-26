# 25.12.7 package feeds for mipsel_mips32
{
  sha256sums = {
    hash = "sha256-roWmxczfFSg6T8QmUyaTHqWpR3J8VVHHN8K5jh8mdig=";
    name = "mipsel_mips32-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/base/";
    sourceInfo = {
      hash = "sha256-DzxPf0IFFkvRtaQ7IuZJa+1G/IhdncgRndDOZgzK1qc=";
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
      hash = "sha256-zPdkR1/qxit/2MaSWXTkhD8sxsbYEu8P7VCSMqLP3ko=";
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
      hash = "sha256-DPunFSFVSUBbTzzK6cap5tb1mSRwTrzRQ1joU5SDAtk=";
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
      hash = "sha256-QOi5XfFAc9aWYwVH3uuzmuVyXDz3l59YDkyzLIt4F0k=";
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
      hash = "sha256-LU9ttdRoabKm6jAR2+A4RIe9QUCnsQ4loxlB3g/UFNA=";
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
