# 25.12.7 package feeds for mips_24kc
{
  sha256sums = {
    hash = "sha256-RUwXN7+xWEO7RwQj5irTzvsKttYPqFSvwn7SENizhbM=";
    name = "mips_24kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/base/";
    sourceInfo = {
      hash = "sha256-vitf4aLqEVKcASraDSACPi233FgtwQb2T2bVI11A12g=";
      name = "mips_24kc-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/base/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/luci/";
    sourceInfo = {
      hash = "sha256-daGuDgo+S3uXFt8UkMng7qihRYPYe21aSNkgwY2sldw=";
      name = "mips_24kc-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/luci/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/packages/";
    sourceInfo = {
      hash = "sha256-P6ab0gV/v2WvPKCAaSa/8x5AEQvqOEGgZCzCUvOqRHg=";
      name = "mips_24kc-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/packages/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/routing/";
    sourceInfo = {
      hash = "sha256-15EvThkGkk7PigzM9vGk5aM4/arVIhPqE8l7Q3mWx40=";
      name = "mips_24kc-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/routing/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/telephony/";
    sourceInfo = {
      hash = "sha256-3Vhp+iYnxRoP9PwwrUjJOgzlgb5zzyBQBfyWeZJbxsg=";
      name = "mips_24kc-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/telephony/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
