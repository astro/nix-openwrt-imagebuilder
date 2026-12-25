# 25.12.7 package feeds for armeb_xscale
{
  sha256sums = {
    hash = "sha256-hI7cTLXlZvDU0f/oGTZRsVaY7m2A/UYLCEuKgY70gVs=";
    name = "armeb_xscale-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/base/";
    sourceInfo = {
      hash = "sha256-fuvU34Jxa1Zua+2bueDl69BLtiE0RVwYOlbDChFkQow=";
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
      hash = "sha256-VCgNSVrH05i0rUm4arbdvk0y1ow0xGq+eB8dbWFmEC8=";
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
      hash = "sha256-EEe9qDeEWXgofsEWF4K/PnkYNwSnuYmKY98nvfV3538=";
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
      hash = "sha256-gi6Wu8Yu589LNlDBQNDGlLbYMwr3M7aCf+HGha14sHY=";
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
      hash = "sha256-CARIvHsL0JfX09SkrwDnHJ0BLpVBiu36nEWm66s+h4U=";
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
