# 25.12.7 package feeds for loongarch64_generic
{
  sha256sums = {
    hash = "sha256-8/xGF/Jxo+0ZzNGxLQoyINjurPo3AH7hk95Q7lmTy3k=";
    name = "loongarch64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/base/";
    sourceInfo = {
      hash = "sha256-ZaxKC0Ei/4teME0DMvrltSkRew0ZWHp2csolvWWrm2o=";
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
      hash = "sha256-Qu7qY3GeuG2IyDhjvGV8O8KlkzQLQ4wiPzF2BL8XkN0=";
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
      hash = "sha256-ZTonfunLqX0EiLwqo7ggPrhoMGqC4f3hAZlgG/V7Wfw=";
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
      hash = "sha256-u3GNmYoMzD5/J4PQY6FX3bSjd2k8oATuSwTz2tXZtKY=";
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
      hash = "sha256-V+rP0UmsDw2lXBAPJnm5VIa7/xoh0304+wrHBlMdqEU=";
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
