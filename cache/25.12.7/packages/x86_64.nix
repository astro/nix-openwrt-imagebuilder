# 25.12.7 package feeds for x86_64
{
  sha256sums = {
    hash = "sha256-M5FFzFlkMhu/6esqjQn+5Qs+KB2CH4KNi8pmXbwFFUc=";
    name = "x86_64-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/base/";
    sourceInfo = {
      hash = "sha256-+K9HfG/qqzptpugL+b0kWp/cEUPotN4rn5j+lDLoN+U=";
      name = "x86_64-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/base/packages.adb";
    };
    packages =
      let
        p = ./x86_64/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/luci/";
    sourceInfo = {
      hash = "sha256-T8BJqKrlVanzScl8xQJX/06yAQBfc9Dt1yVcNUYL0dE=";
      name = "x86_64-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/luci/packages.adb";
    };
    packages =
      let
        p = ./x86_64/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/packages/";
    sourceInfo = {
      hash = "sha256-Eocv/hShcjaGT6pk5KsvlLzCQw9Ke0zpp+IOmYznwwU=";
      name = "x86_64-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/packages/packages.adb";
    };
    packages =
      let
        p = ./x86_64/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/routing/";
    sourceInfo = {
      hash = "sha256-iuhUAA/XVymWMWmo20yKXudhrty1WNei/UXqyPqKqKI=";
      name = "x86_64-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/routing/packages.adb";
    };
    packages =
      let
        p = ./x86_64/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/telephony/";
    sourceInfo = {
      hash = "sha256-lvvvaNHdU3CBaHGlI5NGeYOjo8zPyvgz8TiBn7TCqI4=";
      name = "x86_64-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/telephony/packages.adb";
    };
    packages =
      let
        p = ./x86_64/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
