# 25.12.7 package feeds for riscv64_generic
{
  sha256sums = {
    hash = "sha256-WK/NC987YLo3PYvMnh/NWrjFZLKkS2/4UgkEupWCiag=";
    name = "riscv64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/riscv64_generic/base/";
    sourceInfo = {
      hash = "sha256-G1ya9pna/iu2F2fVy2EjvIVEG6fTTK10VSvTysORHGs=";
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
      hash = "sha256-iRxy1aZbk/Xet54byd+kTngWJDJHt/AnMzzdlkC/uYg=";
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
      hash = "sha256-rxOEBc9npD1E6D6xN5CyIBgPLCnLHEVE0q8AF+Y6Jb8=";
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
      hash = "sha256-Ebb32YjSZjFRwu6mZCbLlCQo4dzDvmEjfR4RuF5ULgI=";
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
      hash = "sha256-VsWfLS/Ec5otrUr8OZseHixF0359EkkEIkugZ9r2Rjw=";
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
