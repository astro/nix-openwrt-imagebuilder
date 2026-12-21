# 25.12.7 package feeds for loongarch64_generic
{
  sha256sums = {
    hash = "sha256-+0Aq09wALrgH8GI2IfwQ2dgF4fCJ7vrZwFHzOSmkdA4=";
    name = "loongarch64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/base/";
    sourceInfo = {
      hash = "sha256-91wTVM1MTWiwOakp6sWg66TyuTEeC+optgFI90vp5eg=";
      name = "loongarch64_generic-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/base/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/luci/";
    sourceInfo = {
      hash = "sha256-tlISB4CC7kMp6vQ0HT+l+pAY3fOeQER5bxKuTASkdVk=";
      name = "loongarch64_generic-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/luci/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/packages/";
    sourceInfo = {
      hash = "sha256-qz4tcGLIDEwRx4KpaAuez5auBEydVyz/rBOwoUUcKgM=";
      name = "loongarch64_generic-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/packages/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/routing/";
    sourceInfo = {
      hash = "sha256-uUVuZRRKXwJvrKimkjhafjDQzBcQZEXTyAXSIe93WCs=";
      name = "loongarch64_generic-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/routing/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/telephony/";
    sourceInfo = {
      hash = "sha256-sbrs3lcvVsfXk2boygVQntHjgkc5YF+2ZKfLVwSa6Ho=";
      name = "loongarch64_generic-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/telephony/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
