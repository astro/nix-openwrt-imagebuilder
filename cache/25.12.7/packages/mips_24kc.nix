# 25.12.7 package feeds for mips_24kc
{
  sha256sums = {
    hash = "sha256-DWSHAjJ1NnJrBAX1ylReJLFSSdXNWlOo3SSljUtZm3U=";
    name = "mips_24kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/base/";
    sourceInfo = {
      hash = "sha256-HV6GfPw9toWKPogHou/z2Cc9He2uhTy/84xs0hNYMio=";
      name = "mips_24kc-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/base/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/luci/";
    sourceInfo = {
      hash = "sha256-5+z3Vqbw+qzc7k2ncYMeiS2+IyC/eLzdurXz+FP6fPk=";
      name = "mips_24kc-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/luci/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/packages/";
    sourceInfo = {
      hash = "sha256-bITplT1LwdMZOn40P1feqckmx2kVzMdDh62ofhfZXHY=";
      name = "mips_24kc-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/packages/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/routing/";
    sourceInfo = {
      hash = "sha256-GjvUTvrqA46InIpIceSW9ynSm2FktTa/PAP4ZYV92iE=";
      name = "mips_24kc-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/routing/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/telephony/";
    sourceInfo = {
      hash = "sha256-FqmrcAFSzp5phtNPBYdCYDpwCg35opnAchpYZF2ptD0=";
      name = "mips_24kc-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/telephony/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
