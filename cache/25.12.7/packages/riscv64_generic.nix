# 25.12.7 package feeds for riscv64_generic
{
  sha256sums = {
    hash = "sha256-aaxE9igajCgrAHqvIMaShmJoYxOEm/s+3kFe3FTO7Fo=";
    name = "riscv64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/base/";
    sourceInfo = {
      hash = "sha256-dqMh1wA5iHNhQVRNCjeVu9msNzPp0R7Ex6wU02jycYs=";
      name = "riscv64_generic-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/base/packages.adb";
    };
    packages =
      let
        p = ./riscv64_generic/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/luci/";
    sourceInfo = {
      hash = "sha256-Mkhws/2xeHFqAC3xVU2LZoOa5V7+EEZaKWIQnEZ6+es=";
      name = "riscv64_generic-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/luci/packages.adb";
    };
    packages =
      let
        p = ./riscv64_generic/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/packages/";
    sourceInfo = {
      hash = "sha256-ISVhQr6YYM0dyaJlr5R5xzWQj3koZRtvDl94eEsK4sU=";
      name = "riscv64_generic-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/packages/packages.adb";
    };
    packages =
      let
        p = ./riscv64_generic/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/routing/";
    sourceInfo = {
      hash = "sha256-FcesWPdfd2cV5CfZz8Z+gAYApe06UI3nXDPOvxSTeEw=";
      name = "riscv64_generic-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/routing/packages.adb";
    };
    packages =
      let
        p = ./riscv64_generic/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/telephony/";
    sourceInfo = {
      hash = "sha256-XUKmL/HaSPQalTeCM2KGYamuL1xjIp7NespK+DonOb8=";
      name = "riscv64_generic-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/telephony/packages.adb";
    };
    packages =
      let
        p = ./riscv64_generic/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
