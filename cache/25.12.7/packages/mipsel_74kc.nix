# 25.12.7 package feeds for mipsel_74kc
{
  sha256sums = {
    hash = "sha256-SMPYJ05gXV9DvuUlbnLu2FiJs4V/HVoDfH4nPpAN5nU=";
    name = "mipsel_74kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/base/";
    sourceInfo = {
      hash = "sha256-YxRSFi76ylZukpE10MGLZb8rnUhqOyxagNdMd2sRhFY=";
      name = "mipsel_74kc-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/base/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/luci/";
    sourceInfo = {
      hash = "sha256-sl/jzBNEFg0+GRB3UU0pwKSwlDkSApUNuB/qyQ1YW8k=";
      name = "mipsel_74kc-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/luci/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/packages/";
    sourceInfo = {
      hash = "sha256-Qf2yqGeQx1e0pUYncKpvZ/iYuUbYNg58msvwwXLSWFo=";
      name = "mipsel_74kc-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/packages/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/routing/";
    sourceInfo = {
      hash = "sha256-IXAYwzTXzt5nf/krXleWWN7V5R4s9rw00fe+8bCZacs=";
      name = "mipsel_74kc-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/routing/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/telephony/";
    sourceInfo = {
      hash = "sha256-9ByLlilad8bTpw+4F5DGoj7P+QZPYcBx+RU9cygupV0=";
      name = "mipsel_74kc-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/telephony/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
