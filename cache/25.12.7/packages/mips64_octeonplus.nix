# 25.12.7 package feeds for mips64_octeonplus
{
  sha256sums = {
    hash = "sha256-tcCnxZA7W8hxq94SDGp/9DNytp00xgH0CupsdxAZoq8=";
    name = "mips64_octeonplus-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/base/";
    sourceInfo = {
      hash = "sha256-jD/NrQWoXM6DrqJcpgkBxwW9TYsMiaiyvJ2gCVjAaWY=";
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
      hash = "sha256-4BQYs2O/k4NhyesFSTLIroua/qJVTtCRRgP6Sgu/Z6s=";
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
      hash = "sha256-hDkNPYevfm7CyuBmT13s0ZBd7SjLEkouOSqja4FfhoU=";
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
      hash = "sha256-3Cf7Gh6m89YoGsSwq/tPOJxGXKm/abbDiLvOEHe3xIA=";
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
      hash = "sha256-bXx1FgEmqLotY62tv8JBTtN7p1zfGwXBFQMWv2knfO4=";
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
