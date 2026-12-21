# 25.12.7 package feeds for mips_24kc
{
  sha256sums = {
    hash = "sha256-HAsmhu0V5MU9MGEbsVl/WF2fi1pvyRsGwNUYp4cboiQ=";
    name = "mips_24kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/base/";
    sourceInfo = {
      hash = "sha256-R35c5gxP1nKrTkotaTsUjRlV+oDcPW8Xa4qZWdL/0tQ=";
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
      hash = "sha256-/5vp/YIlWfKDK60PHy9Eq5uvBHMpmnsk4hmfpdr9Ftw=";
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
      hash = "sha256-Oda4ckssCp4x8cQIAuyAV4ZjqSBdCqLJREp/0kj0KZA=";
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
      hash = "sha256-DWVBbuwtoaUHLEICBxKLC1pu26j9rKRLKrvV1evZOxo=";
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
      hash = "sha256-haxiq/2kCxK0zaGKqecqjH9aP+Y6TzZ4oW8hMGPpFMs=";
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
