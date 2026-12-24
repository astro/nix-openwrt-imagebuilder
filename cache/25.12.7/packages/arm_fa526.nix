# 25.12.7 package feeds for arm_fa526
{
  sha256sums = {
    hash = "sha256-ZGLUy/RuJ2UhvyN3mxilnTzIRN9QceCiPypJrWNxdDQ=";
    name = "arm_fa526-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/base/";
    sourceInfo = {
      hash = "sha256-2gF5ugvcLFC5Yu+BrmXvv+lQm4JNoV4PQzK7ZI7Zssg=";
      name = "arm_fa526-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/base/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/luci/";
    sourceInfo = {
      hash = "sha256-OTdMXca/2txoMaZJb9ErzCGsgw022HUCTnH/U6Y32GU=";
      name = "arm_fa526-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/luci/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/packages/";
    sourceInfo = {
      hash = "sha256-dY5cG7QwRl0u8PD7HWY4bRUFe1ntpmhST7mSXJDqdyM=";
      name = "arm_fa526-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/packages/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/routing/";
    sourceInfo = {
      hash = "sha256-bM+61oiNKNXzND/mcokDGKIaO7lOWYb1mYp0JV2dCiA=";
      name = "arm_fa526-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/routing/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/telephony/";
    sourceInfo = {
      hash = "sha256-xtwA+CMPnu3TLZAQPLIy9tfGytKSjB1VumR/nzzkHK0=";
      name = "arm_fa526-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_fa526/telephony/packages.adb";
    };
    packages =
      let
        p = ./arm_fa526/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
