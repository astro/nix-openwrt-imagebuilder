# 25.12.7 package feeds for i386_pentium-mmx
{
  sha256sums = {
    hash = "sha256-JdxPIaRZaZrQywQM2GfuHJEeajZKl8kvwWZ37jbKYV4=";
    name = "i386_pentium-mmx-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/base/";
    sourceInfo = {
      hash = "sha256-ym6mh1E/yA0NoWJRKRBoJCEMCPdoIMifkvKT9lYJyuA=";
      name = "i386_pentium-mmx-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/base/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium-mmx/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/luci/";
    sourceInfo = {
      hash = "sha256-vDEWjabDxCLcBBFHsK1iOE7vtvR4XoLv3QCumIjOyaI=";
      name = "i386_pentium-mmx-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/luci/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium-mmx/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/packages/";
    sourceInfo = {
      hash = "sha256-C/agt5XuET7OzjLdaZ0YRno0y0Xvq0tuKsNs+rWeqsY=";
      name = "i386_pentium-mmx-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/packages/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium-mmx/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/routing/";
    sourceInfo = {
      hash = "sha256-uX/r+vAku3vTptFxdMhT3OIIjqBFOindhj5fThDMfS0=";
      name = "i386_pentium-mmx-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/routing/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium-mmx/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/telephony/";
    sourceInfo = {
      hash = "sha256-SQA47GqsxP2t5WgfId7sAg6ttF57xexzT5MkvRJB9vQ=";
      name = "i386_pentium-mmx-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/telephony/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium-mmx/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
