# 25.12.7 package feeds for powerpc_464fp
{
  sha256sums = {
    hash = "sha256-xeJJAA9ywZkSWQl3LPy9LLpiyEJnICeKNfHqSyAF5s4=";
    name = "powerpc_464fp-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/base/";
    sourceInfo = {
      hash = "sha256-yjU1mURztjvgeo0OHPnvyUsHIkYEuns986ZqG2sC3lU=";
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
      hash = "sha256-bt8LL7H4j5SB9pGRaOrDpHH/CI4oJn1dGZ3eGGZG27A=";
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
      hash = "sha256-9QF6/GAL5YY/g+5z9kKFY2RXovB3/LplEOejnV7of+s=";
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
      hash = "sha256-yjL3QOPvcMXzZ5IY6GLbO5LBP8bNrwjGJyENtVDkCBs=";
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
      hash = "sha256-74g4sp4/w64nKaKLHCLx/pfJlV9tUk+KWyL/zzZ/3As=";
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
