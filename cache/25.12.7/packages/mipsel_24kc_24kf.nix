# 25.12.7 package feeds for mipsel_24kc_24kf
{
  sha256sums = {
    hash = "sha256-RYWThZKINAJfkFcytGyKVeCsj3gj8VNEnSzwZqterqc=";
    name = "mipsel_24kc_24kf-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/base/";
    sourceInfo = {
      hash = "sha256-nzoSBEGljA70xy0iIDSDagkImRkoCrLFcbHbXaxZ+s8=";
      name = "mipsel_24kc_24kf-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/base/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc_24kf/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/luci/";
    sourceInfo = {
      hash = "sha256-KpvDg4N7bT2JW11p5RrBn+S10mohTnZlT0LUWbr6Yf4=";
      name = "mipsel_24kc_24kf-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/luci/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc_24kf/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/packages/";
    sourceInfo = {
      hash = "sha256-uHTDvwIwwr19xiPzDobeF9K58h7trPeDGG8di+9Gr+c=";
      name = "mipsel_24kc_24kf-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/packages/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc_24kf/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/routing/";
    sourceInfo = {
      hash = "sha256-sZK7VqvVJo5MW9kXIKIkFltC4XSsyf3cDzlrv0wDf+A=";
      name = "mipsel_24kc_24kf-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/routing/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc_24kf/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/telephony/";
    sourceInfo = {
      hash = "sha256-xHvSnBthM85Q6Xub/xBRbh/oNXkoFxddVB4uRwGJwqA=";
      name = "mipsel_24kc_24kf-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc_24kf/telephony/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc_24kf/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
