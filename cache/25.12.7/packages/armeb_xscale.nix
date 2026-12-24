# 25.12.7 package feeds for armeb_xscale
{
  sha256sums = {
    hash = "sha256-hxCBDs5w/qvPI7A/B7k+6sviwT7WRcinOKUa1silVAc=";
    name = "armeb_xscale-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/base/";
    sourceInfo = {
      hash = "sha256-cL4OZN8lpmV2iK4+BbnmsA680ZNRoni0aGYfEe30xGU=";
      name = "armeb_xscale-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/base/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/luci/";
    sourceInfo = {
      hash = "sha256-Nnd+gk7xZ/1HcYZc5661sRHGxJN2Av/dlUYkPPruWLg=";
      name = "armeb_xscale-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/luci/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/packages/";
    sourceInfo = {
      hash = "sha256-4GGMwX2aFeBnbajycPJD/4JjQWF4mvWquJXYsnIHen0=";
      name = "armeb_xscale-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/packages/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/routing/";
    sourceInfo = {
      hash = "sha256-1UuCFL0bHaqWX0COOLKIVuhK94GTExrhS2xkloWVi3g=";
      name = "armeb_xscale-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/routing/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/telephony/";
    sourceInfo = {
      hash = "sha256-wFqiymLQSZQ1F+6mvn3Ush2Wg3gXtGLUr9fCjznj+Uo=";
      name = "armeb_xscale-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/telephony/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
