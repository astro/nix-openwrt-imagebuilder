# 25.12.7 package feeds for riscv64_generic
{
  sha256sums = {
    hash = "sha256-/YiaU5fd+gbAzTBgJF5xyqBuvZM3BabwqQU1EM4dI2g=";
    name = "riscv64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/base/";
    sourceInfo = {
      hash = "sha256-XrLrn/ne12fz7wYsu6dJX8osdnUhtHn1UIRPGJVapi4=";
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
      hash = "sha256-2YmuUh3OpwUIcHfLCsPpHib4MkJxpGeNz8YK0dTGg88=";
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
      hash = "sha256-Wuej3HxjoTOVDi7kwW0V4HPUn0KpgAtadsPJGmESMDY=";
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
      hash = "sha256-VxmAmkQsTolCv6W6r8Jd2+g5kKv2CrjpQWKqpqsb1vA=";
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
      hash = "sha256-fvOQSjtbf5Tt6eZUmKmdUJ0/YVjpEY9JtZpyKBar0ns=";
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
