# 25.12.7 package feeds for loongarch64_generic
{
  sha256sums = {
    hash = "sha256-ROxlaLDHrCNxXBbtiK1QopWUlsvoCcdrx5iAMuKOxnQ=";
    name = "loongarch64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/base/";
    sourceInfo = {
      hash = "sha256-0LwPpt+JBZ5LbrvLg9m+BVAJO2mrxGhrPctVlpzF/4s=";
      name = "loongarch64_generic-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/base/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/luci/";
    sourceInfo = {
      hash = "sha256-QVOxnUAYPOgPa50rhGMDWAge6xrXWcrSoAzs0Jb+jXs=";
      name = "loongarch64_generic-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/luci/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/packages/";
    sourceInfo = {
      hash = "sha256-eeG2VGoWMlSfuA2Mm37DuB4kPmD8rAXuuLfobxryGcg=";
      name = "loongarch64_generic-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/packages/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/routing/";
    sourceInfo = {
      hash = "sha256-HE+072bwFc06QMOweZZaGG3mOweKwYyZE6eCq4u+3FE=";
      name = "loongarch64_generic-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/routing/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/telephony/";
    sourceInfo = {
      hash = "sha256-vQ7AOqkYCFJVM03TzKA9NlsAVj8A6hQKt/IdoVQCNDk=";
      name = "loongarch64_generic-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/telephony/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
