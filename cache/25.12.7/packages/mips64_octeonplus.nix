# 25.12.7 package feeds for mips64_octeonplus
{
  sha256sums = {
    hash = "sha256-jL6kd7QqIIOHCe+eAWAh9xKbe7hyXeBEZS/ksI97T5o=";
    name = "mips64_octeonplus-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/base/";
    sourceInfo = {
      hash = "sha256-AM6IP/oERkB6y6dzFCE5xV9FkCm0GBu5FDHNsjemPVs=";
      name = "mips64_octeonplus-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/base/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/luci/";
    sourceInfo = {
      hash = "sha256-You6Z921lNHJFF+eBMyXkTqezstK4cc2raL7IuvGUFU=";
      name = "mips64_octeonplus-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/luci/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/packages/";
    sourceInfo = {
      hash = "sha256-J8qp20qn+1DKwBRx0gL5W7+M6t4VjNBK0zyO8Pvvoss=";
      name = "mips64_octeonplus-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/packages/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/routing/";
    sourceInfo = {
      hash = "sha256-BDPeCRon503CofcrItugxtLClbmfUB81yvS/c1XfdMg=";
      name = "mips64_octeonplus-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/routing/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/telephony/";
    sourceInfo = {
      hash = "sha256-9EGHyCdAR1v6ZOCCZeyPO67VHkDo1kpy0FTJOm932es=";
      name = "mips64_octeonplus-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/telephony/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
