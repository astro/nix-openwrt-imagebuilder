# 25.12.7 package feeds for aarch64_generic
{
  sha256sums = {
    hash = "sha256-T4WzKjVAOMgENDBoY7jYwKz2AWIrYKQIEvSEFsceQCY=";
    name = "aarch64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/base/";
    sourceInfo = {
      hash = "sha256-UAZSf4JtTImT16kAU8wkmaL0a7mjWiRp924BBbaXudc=";
      name = "aarch64_generic-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/base/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/luci/";
    sourceInfo = {
      hash = "sha256-0Gi29+KDfEN5gHTNmvbm1EJ9SmZshxbvDw7s19Ph+j4=";
      name = "aarch64_generic-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/luci/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/packages/";
    sourceInfo = {
      hash = "sha256-l7lf3v4wJYSJbRJTOuXbsn90B/y+lcnztqkIKQwNqfI=";
      name = "aarch64_generic-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/packages/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/routing/";
    sourceInfo = {
      hash = "sha256-yQlSpD3pYx1VtrKbDrbwYprhmGe949+dAgYZ7RrWgcQ=";
      name = "aarch64_generic-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/routing/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/telephony/";
    sourceInfo = {
      hash = "sha256-YI4r7hh9bWv2iKDeD7EePl/z8X/N4irAmx+TV9F+xso=";
      name = "aarch64_generic-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/telephony/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
