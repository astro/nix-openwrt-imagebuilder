# 25.12.7 package feeds for i386_pentium4
{
  sha256sums = {
    hash = "sha256-XrVPkk4fXot4HNx4JqLZtoK2k7XgWKi5yJu8IyHoy5M=";
    name = "i386_pentium4-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/base/";
    sourceInfo = {
      hash = "sha256-/vLEfui/9CYUffokNWyAyaKXezmQjc1+Ks22MebF/xQ=";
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
      hash = "sha256-0EJXGLTnDYv2Z5Ra3/92K2zLoxLhXQCB0mihcFBDSBM=";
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
      hash = "sha256-mYmr2cC2LrTkNilYf84z/kIf+f3k3wWeA0tgNyXy/GY=";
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
      hash = "sha256-tXH+3tuFoC2lNz4I+vjoU4VebrFUKOqdA6gCv9qV6Ns=";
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
      hash = "sha256-Dr/SRrjiGjDLU1ju4nyRHcCB3fsCf27vmZrBVUDzjEM=";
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
