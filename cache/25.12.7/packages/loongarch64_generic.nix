# 25.12.7 package feeds for loongarch64_generic
{
  sha256sums = {
    hash = "sha256-u6dkDGrXd6JMoV2GyEU3iMUisiYXXpjLs/AGI3EqSgc=";
    name = "loongarch64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/base/";
    sourceInfo = {
      hash = "sha256-8Ps+nyFSLktuQx5QTm9xfnEgoe7SZlaMPb1EmUmIZTA=";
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
      hash = "sha256-EaTZ8v6+IbZCoGJtMSYRrjAYGn2JIocMoiejtljMnzc=";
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
      hash = "sha256-aZrYV9ahSaDKdq0sBQvQx8P8axO5TTKMfEpPGBFV/TA=";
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
      hash = "sha256-LTN4aV4V0u+LDEeWXQA4GDTMRkXAt082UIRlSM2n4z0=";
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
      hash = "sha256-Qv2VnGKCGsxNDpV4Ed5TWv+6trvhfN+tKSAGYosaTCM=";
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
