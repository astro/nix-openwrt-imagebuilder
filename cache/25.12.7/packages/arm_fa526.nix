# 25.12.7 package feeds for arm_fa526
{
  sha256sums = {
    hash = "sha256-dN0b8DCudzNF0yiBYf6naVX6FZwDsveqmzBC1pWB0AQ=";
    name = "arm_fa526-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/base/";
    sourceInfo = {
      hash = "sha256-Iz7XtlTIrY5Aynqp0Mp1lL9wk6qa8ekfTbOEOc5BkW4=";
      name = "arm_fa526-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/base/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/luci/";
    sourceInfo = {
      hash = "sha256-E9i6RuIPZSn+4icq8pGNQLr97QlNilT5Y9OBrVF2rCc=";
      name = "arm_fa526-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/luci/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/packages/";
    sourceInfo = {
      hash = "sha256-aoHEHhkzDqFGmlHBIOidaJDX7/YwwBiCTGyjrMfyj68=";
      name = "arm_fa526-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/packages/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/routing/";
    sourceInfo = {
      hash = "sha256-KPQSirgrykB9wlDNrIoaql2UjbSTQ1bl79J7RvK2jI4=";
      name = "arm_fa526-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/routing/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/telephony/";
    sourceInfo = {
      hash = "sha256-QTjD6kKD4yBJpUfTkluivG+mc0SoMrrev1CU/DS+FF0=";
      name = "arm_fa526-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/telephony/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
