# 25.12.7 package feeds for mipsel_24kc
{
  sha256sums = {
    hash = "sha256-i/Jq/ASzyptWasa/P5GrP8AT0B566Xv5bjo+AyoetK4=";
    name = "mipsel_24kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/base/";
    sourceInfo = {
      hash = "sha256-dTi+WleIjl00UPWthO+lxrn6PwCa+Lfir+RcwfJX5Tk=";
      name = "mipsel_24kc-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/base/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/luci/";
    sourceInfo = {
      hash = "sha256-W/+iiNbMsJQUONNkhSH0lVmSabAIxiZA9pbhMg0wxWM=";
      name = "mipsel_24kc-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/luci/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/packages/";
    sourceInfo = {
      hash = "sha256-akiaYMKk71I07ZV1rt7myUBf3oXYvVTjFOCY7jSdNB0=";
      name = "mipsel_24kc-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/packages/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/routing/";
    sourceInfo = {
      hash = "sha256-JItpjZEUsPQ5K2TBNRjQnCTO3rdLGXPRAwf/pkK+VNY=";
      name = "mipsel_24kc-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/routing/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/telephony/";
    sourceInfo = {
      hash = "sha256-GsktL0fYlMkRZ0n4ZfS5YYYf7KEkutzHraLnzwWSaKk=";
      name = "mipsel_24kc-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/telephony/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
