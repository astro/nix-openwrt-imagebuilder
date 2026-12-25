# 25.12.7 package feeds for mipsel_mips32
{
  sha256sums = {
    hash = "sha256-D6AO/l7ngUFSWOzVk7E6zSnZAtnXB7frzpFt8DvhNvI=";
    name = "mipsel_mips32-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/base/";
    sourceInfo = {
      hash = "sha256-JAtKiQqhtAKS0x9OOLj2S2UDR2ESAxfzOBkEg1CuYJ8=";
      name = "mipsel_mips32-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/base/packages.adb";
    };
    packages =
      let
        p = ./mipsel_mips32/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/luci/";
    sourceInfo = {
      hash = "sha256-WJj6n8K4tD2Tifkt/LrqUUFYjHSIijJbVwRWy8OQsWE=";
      name = "mipsel_mips32-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/luci/packages.adb";
    };
    packages =
      let
        p = ./mipsel_mips32/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/packages/";
    sourceInfo = {
      hash = "sha256-wmxyvclKdcWbAoZa2vS9MkRlHidTDu3Qz7fqi91nJxA=";
      name = "mipsel_mips32-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/packages/packages.adb";
    };
    packages =
      let
        p = ./mipsel_mips32/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/routing/";
    sourceInfo = {
      hash = "sha256-xddpHprgMsQjjvKF+AydLJCk7z4X+QLXxb29FUz7pgI=";
      name = "mipsel_mips32-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/routing/packages.adb";
    };
    packages =
      let
        p = ./mipsel_mips32/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/telephony/";
    sourceInfo = {
      hash = "sha256-PhkBhW/uJeOBKDIyxZKVlZ61KMLM6IN3hbpumBVX7Fw=";
      name = "mipsel_mips32-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_mips32/telephony/packages.adb";
    };
    packages =
      let
        p = ./mipsel_mips32/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
