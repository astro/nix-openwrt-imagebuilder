# 25.12.7 package feeds for riscv64_generic
{
  sha256sums = {
    hash = "sha256-r8Yss4Q3vE8MAVQTsP+TD6gczlgFFBmH9AXMekRy+pU=";
    name = "riscv64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/base/";
    sourceInfo = {
      hash = "sha256-h/YcpeSgxD/Ju5pGVw6oSzL3JGCoQSG5QyB7QgIVAcQ=";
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
      hash = "sha256-rBANyGrtNMfABJPuXMuJSbOZuxop2eE7ZG5ac1qOCNw=";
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
      hash = "sha256-lGbD0dhFaSZi6/3aSbfU/MaQSmomhGP4As5oWm0CHJ0=";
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
      hash = "sha256-m0PZIidzzaaiN6N9NrPmTaDODko4IfbMZnfZJunIGWo=";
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
      hash = "sha256-LEt8zGYFIvxmXIgiwT5ynRqTDsSk5k2VxfFkaxib1EY=";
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
