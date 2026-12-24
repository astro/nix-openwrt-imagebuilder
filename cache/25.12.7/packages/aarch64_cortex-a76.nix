# 25.12.7 package feeds for aarch64_cortex-a76
{
  sha256sums = {
    hash = "sha256-tqOLsQrDSQxNCht/OaZpRwjsp+BczmUvwf6A+PD3RJ8=";
    name = "aarch64_cortex-a76-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a76/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a76/base/";
    sourceInfo = {
      hash = "sha256-oTUemy56BHGZgubRFGUAeopp25wS+lYEGpv1uLeN2R0=";
      name = "aarch64_cortex-a76-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a76/base/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a76/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a76/luci/";
    sourceInfo = {
      hash = "sha256-8XERQJ7/LkQHSGrjGoBl5wZb0ee2oFtH0GrKtRUrnUc=";
      name = "aarch64_cortex-a76-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a76/luci/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a76/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a76/packages/";
    sourceInfo = {
      hash = "sha256-UutfdIAJTiFzuJM3m1LGV7Opb4UmnjesGw+RvYHLnzk=";
      name = "aarch64_cortex-a76-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a76/packages/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a76/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a76/routing/";
    sourceInfo = {
      hash = "sha256-OEhYeIw4/XAJCfWcm3Aed+PVK2D7iZ2cHe3pDiVwo5Y=";
      name = "aarch64_cortex-a76-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a76/routing/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a76/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a76/telephony/";
    sourceInfo = {
      hash = "sha256-MZDtY67JUsSslNPKrzZu2x+pXlua05orYymL4DhJMf4=";
      name = "aarch64_cortex-a76-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a76/telephony/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a76/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
