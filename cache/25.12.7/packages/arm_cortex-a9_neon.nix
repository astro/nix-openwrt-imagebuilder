# 25.12.7 package feeds for arm_cortex-a9_neon
{
  sha256sums = {
    hash = "sha256-KI610Qq7GYsuYSvYU9up8eshcW8Ny2ISqx0fCjqoYHQ=";
    name = "arm_cortex-a9_neon-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/base/";
    sourceInfo = {
      hash = "sha256-dTTWLpY0JxWNtHV9Z/xlzBTX2E6vaA9wGk2xhJ9kyzA=";
      name = "arm_cortex-a9_neon-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/base/packages.adb";
    };
    packages =
      let
        p = ./arm_cortex-a9_neon/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/luci/";
    sourceInfo = {
      hash = "sha256-anJF+NYLRoJcYsx1U1atkDzT9uUZJOlDOmq37OURqbM=";
      name = "arm_cortex-a9_neon-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/luci/packages.adb";
    };
    packages =
      let
        p = ./arm_cortex-a9_neon/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/packages/";
    sourceInfo = {
      hash = "sha256-6AUiBV4Dp/MqGCbr+y7o4q1cRRbnO1Td9bRdK6LahOc=";
      name = "arm_cortex-a9_neon-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/packages/packages.adb";
    };
    packages =
      let
        p = ./arm_cortex-a9_neon/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/routing/";
    sourceInfo = {
      hash = "sha256-9cik2XY4j19bnaBe0vGw6luQQkLFoJyvQYPvRfV0+cQ=";
      name = "arm_cortex-a9_neon-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/routing/packages.adb";
    };
    packages =
      let
        p = ./arm_cortex-a9_neon/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/telephony/";
    sourceInfo = {
      hash = "sha256-um6perIa+ikXPnyorUSJW+14r5yz/6sOCZPyH3K912k=";
      name = "arm_cortex-a9_neon-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/arm_cortex-a9_neon/telephony/packages.adb";
    };
    packages =
      let
        p = ./arm_cortex-a9_neon/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
