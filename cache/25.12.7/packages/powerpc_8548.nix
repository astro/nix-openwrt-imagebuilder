# 25.12.7 package feeds for powerpc_8548
{
  sha256sums = {
    hash = "sha256-jOaSu5R6ZFlAwzK6jqODnUZVuI806zMhxEQCtb9faW4=";
    name = "powerpc_8548-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/base/";
    sourceInfo = {
      hash = "sha256-8bq5DfDilqTTasjekYF029XZjuYMXeZjcxsMuu1fmcU=";
      name = "powerpc_8548-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/base/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/luci/";
    sourceInfo = {
      hash = "sha256-T1tnpt36a2v18D0RZwL6nMjOH1jfsKYgWRpCqgcPJmQ=";
      name = "powerpc_8548-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/luci/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/packages/";
    sourceInfo = {
      hash = "sha256-W9n/yrATu5rMNYIdyBNdF0zMsZpg96Jr775hgEUgFBs=";
      name = "powerpc_8548-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/packages/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/routing/";
    sourceInfo = {
      hash = "sha256-toJ069goM/k7PcBCVwALoYb50/HTGkAKtu6MfT6S4Wo=";
      name = "powerpc_8548-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/routing/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/telephony/";
    sourceInfo = {
      hash = "sha256-5D6DiIMUcMyVqgouKpCymGyXsKb/TbfySoLorlw1y/s=";
      name = "powerpc_8548-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/telephony/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
