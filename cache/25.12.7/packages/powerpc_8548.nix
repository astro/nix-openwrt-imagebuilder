# 25.12.7 package feeds for powerpc_8548
{
  sha256sums = {
    hash = "sha256-XUfcFJjrUoRlffxQFbzSpQyISfCZ5FWl2j+/bs1kRtw=";
    name = "powerpc_8548-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/base/";
    sourceInfo = {
      hash = "sha256-fVkK7l4PkEzhUB9T7GZ2/nWc3T4i6AzpOb7H3OhdUys=";
      name = "powerpc_8548-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/base/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/luci/";
    sourceInfo = {
      hash = "sha256-ZrNsb7tV8jkcDwTgutzHWqUiPhoY5XPWOiH9qnv71PE=";
      name = "powerpc_8548-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/luci/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/packages/";
    sourceInfo = {
      hash = "sha256-lEUds6UyVUrCaOVTIIjMdB3t5m4QWwsdU/LISCTqlEo=";
      name = "powerpc_8548-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/packages/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/routing/";
    sourceInfo = {
      hash = "sha256-8Veqa1L5PB1KxvdZHKRPwsHE9wz0Oesn/JZinCScxnM=";
      name = "powerpc_8548-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/routing/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/telephony/";
    sourceInfo = {
      hash = "sha256-ve3+vd/s9RPe07sjQMJI/Q0bX/s4YLmy01hMxKCd0hs=";
      name = "powerpc_8548-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/telephony/packages.adb";
    };
    packages =
      let
        p = ./powerpc_8548/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
