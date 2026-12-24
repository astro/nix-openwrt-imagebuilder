# 25.12.7 package feeds for arm_arm926ej-s
{
  sha256sums = {
    hash = "sha256-wefs4qjd+fCi7KlG+mzpW02EXgUKkvoIbc4oiBaVCEk=";
    name = "arm_arm926ej-s-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/base/";
    sourceInfo = {
      hash = "sha256-fUIyNuyx3SeaUfEFj2+zweU/lxipB66/02M7gZjwjF4=";
      name = "arm_arm926ej-s-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/base/packages.adb";
    };
    packages =
      let
        p = ./arm_arm926ej-s/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/luci/";
    sourceInfo = {
      hash = "sha256-f93kygw1p4o0pcLafcvFLiT1hy69tcsRlb4VG4ARoyk=";
      name = "arm_arm926ej-s-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/luci/packages.adb";
    };
    packages =
      let
        p = ./arm_arm926ej-s/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/packages/";
    sourceInfo = {
      hash = "sha256-/uLV0V88G5wEJm5emA3+SBABbUZ6sV29Uv8a6S37WuQ=";
      name = "arm_arm926ej-s-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/packages/packages.adb";
    };
    packages =
      let
        p = ./arm_arm926ej-s/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/routing/";
    sourceInfo = {
      hash = "sha256-GXCOI8IvUFqTwMO9v05DPBaf6Si0wsoAlFnrgtR+VKM=";
      name = "arm_arm926ej-s-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/routing/packages.adb";
    };
    packages =
      let
        p = ./arm_arm926ej-s/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/telephony/";
    sourceInfo = {
      hash = "sha256-GeSt/uusgmT8B5nZhlZEZC2FboOtR9ww9ljfoEOIHCY=";
      name = "arm_arm926ej-s-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_arm926ej-s/telephony/packages.adb";
    };
    packages =
      let
        p = ./arm_arm926ej-s/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
