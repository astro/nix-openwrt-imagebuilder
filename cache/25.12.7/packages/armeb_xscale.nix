# 25.12.7 package feeds for armeb_xscale
{
  sha256sums = {
    hash = "sha256-nucH0VYLOptAXCEd31DRUqyuplYA2/Ra0AL75/NG+ts=";
    name = "armeb_xscale-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/armeb_xscale/base/";
    sourceInfo = {
      hash = "sha256-Q6nr72WeNzUQnzOTA5k5PkpQIVrgJbXLDTbdi4typuM=";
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
      hash = "sha256-1g8FhVlNHAuYVnEK05+T/+WX5Q+2PnqcwgNg+XJ5d5M=";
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
      hash = "sha256-A7aKfdW8fubDdmLKXxkQcRQBScFD+iBkXYrsPq8Vdd4=";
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
      hash = "sha256-qfjSsv/pr/Ofr6zxLG1cG8qhqrc7mP+GHV034oWL8AI=";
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
      hash = "sha256-BDrtW8UCOPxRTwQWB6V/S73+v0ZO1BmwPK3wIEtmWBQ=";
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
