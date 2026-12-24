# 25.12.7 package feeds for powerpc_464fp
{
  sha256sums = {
    hash = "sha256-UKBO6vPV6J5i1XA8KQtOvjH9aJRl/aEtjQb8748gUIQ=";
    name = "powerpc_464fp-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/base/";
    sourceInfo = {
      hash = "sha256-7/NJ8D6CzpNMjCD5K4orfP7DZDnI76xXJ4Gj/ZSDot8=";
      name = "powerpc_464fp-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/base/packages.adb";
    };
    packages =
      let
        p = ./powerpc_464fp/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/luci/";
    sourceInfo = {
      hash = "sha256-EN1g0jIdXXDNlH4yExJuHg6Ew/WkhdXNiauxOiizQ5U=";
      name = "powerpc_464fp-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/luci/packages.adb";
    };
    packages =
      let
        p = ./powerpc_464fp/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/packages/";
    sourceInfo = {
      hash = "sha256-AKtF4Xhc3zL2ckgpCDXzi2ABHgK4b1KKwx70QilGypk=";
      name = "powerpc_464fp-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/packages/packages.adb";
    };
    packages =
      let
        p = ./powerpc_464fp/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/routing/";
    sourceInfo = {
      hash = "sha256-dRgBAIMfecFMFamnr3OAnEgMTCol2uijFxd/H7wyXAM=";
      name = "powerpc_464fp-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/routing/packages.adb";
    };
    packages =
      let
        p = ./powerpc_464fp/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/telephony/";
    sourceInfo = {
      hash = "sha256-zA8bwa7s/ww+PXPc3Xky8uwk00L7x0kwQZCUNBL9CAg=";
      name = "powerpc_464fp-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_464fp/telephony/packages.adb";
    };
    packages =
      let
        p = ./powerpc_464fp/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
