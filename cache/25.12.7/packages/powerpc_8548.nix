# 25.12.7 package feeds for powerpc_8548
{
  sha256sums = {
    hash = "sha256-TclQPFd0nJxkfDAZJq9ZxrWcreT0HYxz58Yuk6NkPGk=";
    name = "powerpc_8548-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc_8548/base/";
    sourceInfo = {
      hash = "sha256-PAeehQ3IU8mZAFYkOI7g9Yr/Nc4gzmDFWcgrbeWmLyI=";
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
      hash = "sha256-xXYrXjnlY6+ecUNwXpFJ1HrK4pLOHuoVPpJKuxw80+U=";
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
      hash = "sha256-IuAq0P/q8KjwJZLQXrapoVrFjPkqI9dhNhcQudGREF8=";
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
      hash = "sha256-ACArBzetYv2EZjzGw+fuoeZCrCtBO14ZCHOmfZ4mcZ8=";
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
      hash = "sha256-9chFUUkU2GKT3CCsavwJMZJ60mpR0T4GRzyGebFoaPc=";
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
