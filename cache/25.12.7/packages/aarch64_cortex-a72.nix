# 25.12.7 package feeds for aarch64_cortex-a72
{
  sha256sums = {
    hash = "sha256-0t1oJwPDg+hJ6bwFZZdPCM2C3gRsXx/YAwIDNNpherY=";
    name = "aarch64_cortex-a72-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/base/";
    sourceInfo = {
      hash = "sha256-RZExbgBoBAtvOehEyYmlQ5LrOmJNQWdcaUngKwGlbbI=";
      name = "aarch64_cortex-a72-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/base/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a72/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/luci/";
    sourceInfo = {
      hash = "sha256-Bof+cYQV68UrTttm9g/DUKKmNHXvD4MUTBtz6puVPlo=";
      name = "aarch64_cortex-a72-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/luci/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a72/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/packages/";
    sourceInfo = {
      hash = "sha256-++gC4qY1YXlO22NwtZuEtSzQF9SLkk7U41kgitXszvY=";
      name = "aarch64_cortex-a72-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/packages/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a72/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/routing/";
    sourceInfo = {
      hash = "sha256-P+JE96bJ+zudmO8KXQ4I5vt4E14As6QAOqZ89gVUOfw=";
      name = "aarch64_cortex-a72-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/routing/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a72/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/telephony/";
    sourceInfo = {
      hash = "sha256-bWBn66Kr60gL2OqolBtI4zE7X8zWTuUu3dGg9nbzqsE=";
      name = "aarch64_cortex-a72-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_cortex-a72/telephony/packages.adb";
    };
    packages =
      let
        p = ./aarch64_cortex-a72/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
