# 25.12.7 package feeds for mips64_octeonplus
{
  sha256sums = {
    hash = "sha256-Pov8ddLLBd9/xIVf7z1oCgroGaRs7x3qaqyX7Hpoh2I=";
    name = "mips64_octeonplus-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/base/";
    sourceInfo = {
      hash = "sha256-gYVxVggHZDH2CnbNbvuDE7ek8IDgN+RLie/b6Y2PGe8=";
      name = "mips64_octeonplus-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/base/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/luci/";
    sourceInfo = {
      hash = "sha256-1YnLu3oCLBKo+4kyGI0MoVTbFFviNPxvIGErFwUT8BE=";
      name = "mips64_octeonplus-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/luci/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/packages/";
    sourceInfo = {
      hash = "sha256-DXqC/XMzIUhUWWgnfgvRldTzaYeNsj9JNWFhvNd30/Q=";
      name = "mips64_octeonplus-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/packages/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/routing/";
    sourceInfo = {
      hash = "sha256-He6XCMCIXUH6mn2R6694Z8P7+/nhw+H36yYVWr7MhEM=";
      name = "mips64_octeonplus-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/routing/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/telephony/";
    sourceInfo = {
      hash = "sha256-KNKXMV13pEW7rvAr1cse7XTUVkanhfEfpr0iqAwEkbQ=";
      name = "mips64_octeonplus-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/telephony/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
