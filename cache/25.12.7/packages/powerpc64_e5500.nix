# 25.12.7 package feeds for powerpc64_e5500
{
  sha256sums = {
    hash = "sha256-KrNxFsA4xJqJp9tzZEE4bN2ZHhKt+DgiBFtl5LZl7WU=";
    name = "powerpc64_e5500-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/base/";
    sourceInfo = {
      hash = "sha256-zsP5tUonC6PtajrAytfzs5P8jicSodQo6pF28xDdLNI=";
      name = "powerpc64_e5500-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/base/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/luci/";
    sourceInfo = {
      hash = "sha256-ADlHCYjQXcmEGLr0bo4X0uGissqX6YfXhkwNZCMwGxU=";
      name = "powerpc64_e5500-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/luci/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/packages/";
    sourceInfo = {
      hash = "sha256-RVUf+kFdpY3vQnV6COnT3Q6vKsg4RYdralITyUNqffs=";
      name = "powerpc64_e5500-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/packages/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/routing/";
    sourceInfo = {
      hash = "sha256-W04j8i+vi3ifB2fSTTz2qu4/tOIrcFh7Laby2d1Vh6Q=";
      name = "powerpc64_e5500-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/routing/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/telephony/";
    sourceInfo = {
      hash = "sha256-4RZaCGH6Pa7699HV8yoYgwhb91bEa8fzhmWHgXGnEIE=";
      name = "powerpc64_e5500-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/telephony/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
