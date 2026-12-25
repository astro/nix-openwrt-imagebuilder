# 25.12.7 package feeds for powerpc_8548
{
  sha256sums = {
    hash = "sha256-dY0E4P1QISKfz84LDKgqnIqviI205blrT8FItIt65GM=";
    name = "powerpc_8548-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/base/";
    sourceInfo = {
      hash = "sha256-VQbRW8Zkn6qjqmPuvp9uhDvCkrjMqk7EyewD5zjaW9w=";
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
      hash = "sha256-T64XZ+2PpjX2g5z4jbjtvHnLFs+lSncMd4mNLchorvg=";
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
      hash = "sha256-jcIRJZh0N+teCcP1chcZgwoMI/yQBCNzRBrGHjwOISk=";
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
      hash = "sha256-EQn21/hYX36Sbe7TA7W810X3VyEr9ijo9uDJWv+CW1c=";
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
      hash = "sha256-Us+88bgCYE8zZVkkLA/LXlQA4IBmZfFRpKm67A4CeYY=";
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
