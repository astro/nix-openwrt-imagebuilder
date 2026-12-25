# 25.12.7 package feeds for mipsel_74kc
{
  sha256sums = {
    hash = "sha256-vkNwhvPcm1LC/l/nsP1HaGxmI2Ay+4NfIjaNJZvCnAc=";
    name = "mipsel_74kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/base/";
    sourceInfo = {
      hash = "sha256-EGeXGt/eeFgWwMoTOuAf3QXz+wUiaAXU9sFzW527Hno=";
      name = "mipsel_74kc-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/base/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/luci/";
    sourceInfo = {
      hash = "sha256-9pT5Gq+4Rh6PYepzauA5v4m6TLpjgewMxKi5jtLwAg0=";
      name = "mipsel_74kc-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/luci/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/packages/";
    sourceInfo = {
      hash = "sha256-IzO9M9FYGxr1O0OfSLJkj2d2xzoSL0dbzl1cHyy/nwc=";
      name = "mipsel_74kc-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/packages/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/routing/";
    sourceInfo = {
      hash = "sha256-5fDhBsORyYl5Yul69k4Ea68ho0nd+WPr39WD5FSTGnc=";
      name = "mipsel_74kc-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/routing/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/telephony/";
    sourceInfo = {
      hash = "sha256-OPSPxqj6iL1yd/CL9jJm11Bl4zKeVh0sCHVP4cQO56s=";
      name = "mipsel_74kc-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/telephony/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
