# 25.12.7 package feeds for riscv64_generic
{
  sha256sums = {
    hash = "sha256-6lkiTKab0lXk/3tE1phXDAGryNirj34P+rVDHOgnLR8=";
    name = "riscv64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/base/";
    sourceInfo = {
      hash = "sha256-t9PYNV3UgLHCm8poI5VfUj2rwveM4mzLPa5jiP608V8=";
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
      hash = "sha256-bENsG+h/nw3F9eD/s45NNyPqmrxjjvb9sZa/UrHBXyk=";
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
      hash = "sha256-P5zMz8uksD5q5SNtIssCy3ukps6+lwSB01RLcTYH/JI=";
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
      hash = "sha256-yOmwqtnLpcnqd1tCxCXzsKEGoEtq6lm2n/A0V+5uzEg=";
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
      hash = "sha256-2EkK9gt2k56CBMjVlznLo7UbpFkEhy1advx5kDRneXI=";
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
