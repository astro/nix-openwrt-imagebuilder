# 25.12.7 package feeds for mipsel_24kc
{
  sha256sums = {
    hash = "sha256-5YSbniRgaw4il14bdZ39TOpBD7sO883uhkrR+HwweVE=";
    name = "mipsel_24kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/base/";
    sourceInfo = {
      hash = "sha256-WBuwRCWIj+0ul4tRSiWULZjkE1m7acVhOkjNZJDk3XM=";
      name = "mipsel_24kc-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/base/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/luci/";
    sourceInfo = {
      hash = "sha256-N2e1qQOzPgGn9QJUBE1XgeTqG+esdV1A8EFD+HrLfjE=";
      name = "mipsel_24kc-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/luci/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/packages/";
    sourceInfo = {
      hash = "sha256-Z9xs5Q0KtVSHaf1SxSHn3cUxvoNuwEnAwTYDGExjuGk=";
      name = "mipsel_24kc-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/packages/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/routing/";
    sourceInfo = {
      hash = "sha256-t2UEdij8Z8lJtzviA806TmUef1cS2tftnFAGuitD27Q=";
      name = "mipsel_24kc-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/routing/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/telephony/";
    sourceInfo = {
      hash = "sha256-93wTY9M/s5YEo7edkj7/J3gQrqaYw3d8yMvKuY7NTF4=";
      name = "mipsel_24kc-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/telephony/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
