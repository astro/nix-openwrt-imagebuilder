# 25.12.7 package feeds for i386_pentium4
{
  sha256sums = {
    hash = "sha256-1F/YnaJjCZyNWENIQfDJcPqANN8WJmSTyf8/JWNcHYU=";
    name = "i386_pentium4-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/base/";
    sourceInfo = {
      hash = "sha256-7YWCXt4sUcHrGqi1GqsNzMPPmbBot/Su2E1VJKItmo8=";
      name = "i386_pentium4-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/base/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium4/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/luci/";
    sourceInfo = {
      hash = "sha256-Ku0v6Qm3E2RUzPgdIcG9Y1TKyJI7HEr22YcGjkuJwk8=";
      name = "i386_pentium4-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/luci/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium4/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/packages/";
    sourceInfo = {
      hash = "sha256-aP1b2obTeycQwfs86XFCXR49V64ucfaH1ciuOdGfzwk=";
      name = "i386_pentium4-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/packages/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium4/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/routing/";
    sourceInfo = {
      hash = "sha256-Tk1gw4XM3Qa0id3sffq2j67TxxKWuzBUkqqqwZ6Sv2s=";
      name = "i386_pentium4-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/routing/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium4/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/telephony/";
    sourceInfo = {
      hash = "sha256-NKJxSNE4CXOri2LjP1EUHTvuGhl2iE4x51meMjkpC5Y=";
      name = "i386_pentium4-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/telephony/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium4/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
