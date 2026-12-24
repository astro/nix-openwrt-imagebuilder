# 25.12.7 package feeds for mipsel_mips32
{
  sha256sums = {
    hash = "sha256-XVuprT9mhH8UIp2tRW57/X9Op6frGPWBAZgXBwUQ8mA=";
    name = "mipsel_mips32-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/base/";
    sourceInfo = {
      hash = "sha256-51a0BpsQbeELWxwLjDkDW36XEkIP3+TeoT6k4BYETMo=";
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
      hash = "sha256-UI3YGC4FglL9ezlqrcG79WpNXMn4XESwg7C80RmFxKk=";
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
      hash = "sha256-y7OJV9UKyk9CDICTNtzPFkQ9eYeaRSshzejpNCV1iNk=";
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
      hash = "sha256-TS5vGKiZb6fTpmCnELjKqNZFjsChUi8a7FTr07K+2A4=";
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
      hash = "sha256-8UipDDtzZWCz+VR+k04h11sxmB/B4O7fDnq31Mba4xc=";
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
