# 25.12.7 package feeds for mips_24kc
{
  sha256sums = {
    hash = "sha256-8oKTQLKtJrclcFPKfCYLmVwNoc5Z8a0/4A+hJpHcVo8=";
    name = "mips_24kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/base/";
    sourceInfo = {
      hash = "sha256-NJol/5owFJNRbUXqJRBS570D5W8J3oPt1mhK88DyDuE=";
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
      hash = "sha256-xAX6P5EZ+WN3Rq5A4lHKJEfM6ac8FazaG+SCeFc/P0I=";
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
      hash = "sha256-ziATsBsXqtjz4pZ0fI8fbSI9wqo97qZngnXP29b9jZs=";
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
      hash = "sha256-P9RnE0WC7WryLicuWbtmcWIGWDQ/LFCZbj16NL0fH3M=";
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
      hash = "sha256-xqai3Nw0QaTdxj9lLGVX4UPDPFqlRHUqPBqG3f1qQPU=";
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
