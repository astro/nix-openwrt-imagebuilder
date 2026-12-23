# 25.12.7 package feeds for armeb_xscale
{
  sha256sums = {
    hash = "sha256-AZ77jQqK1rjYvLQYKnztAz6198aLdz/+G5ol9m2FXJQ=";
    name = "armeb_xscale-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/base/";
    sourceInfo = {
      hash = "sha256-IGTt5kD7wB+CiH3UYuL0JkiMtE7A+Z+7cj5zJz9ObAs=";
      name = "armeb_xscale-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/base/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/luci/";
    sourceInfo = {
      hash = "sha256-hw7K4TG1TErTDdYv44itGrd180cL5h+dLUPWveZZgSY=";
      name = "armeb_xscale-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/luci/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/packages/";
    sourceInfo = {
      hash = "sha256-x/jrNTA3L7GcbOfeuyPktvVB5sES5QhhYgUJsyJhkq8=";
      name = "armeb_xscale-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/packages/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/routing/";
    sourceInfo = {
      hash = "sha256-ix2ldldkjIYzDeNMWiwKnOfmWFh/luKJ+igmIavm9TQ=";
      name = "armeb_xscale-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/routing/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/telephony/";
    sourceInfo = {
      hash = "sha256-eynG/i/JT/oZGoavzeaY8CPYu42pp5KbJodQJPMAUD8=";
      name = "armeb_xscale-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/telephony/packages.adb";
    };
    packages =
      let
        p = ./armeb_xscale/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
