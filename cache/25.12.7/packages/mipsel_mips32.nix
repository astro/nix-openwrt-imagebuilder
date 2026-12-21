# 25.12.7 package feeds for mipsel_mips32
{
  sha256sums = {
    hash = "sha256-c0XrUsMSVYeWPYOufaJ0H54KEzEt15OtysyR+UOGNwE=";
    name = "mipsel_mips32-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/base/";
    sourceInfo = {
      hash = "sha256-u49xexSPKAGdprSThZwjyTyyJ0787oWKGx/L8p5BSoM=";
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
      hash = "sha256-uYMx8hWWzA1uef7EVtysU5ZC1w8fVisN1cY/R6TYypM=";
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
      hash = "sha256-OzUd6T1y9Xas1DZxX6AKAoEgs0/Tl9nxwRiVDACYhAw=";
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
      hash = "sha256-+NpCmBZlWgWOPVO1ZJ9Oy/DkL83Dgg/lV29AoNrPiM4=";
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
      hash = "sha256-QGyD2esQRHNenxTXKA1eUeZu7uWaVVzdQ1TQZ3BP2Rc=";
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
