# 25.12.7 package feeds for aarch64_generic
{
  sha256sums = {
    hash = "sha256-Tn3TOLDUgsdCikvbJg4gQiVxxshqgF5k2FcY+Dd9FXc=";
    name = "aarch64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/base/";
    sourceInfo = {
      hash = "sha256-1i+fG8RnN+PuQPP+vvnKzrON0J5rvj9OG5905yNy7Aw=";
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
      hash = "sha256-kT+OQ40jzA3TIAXknT3+rYPCJ3tX3s55gwANmzXK/V4=";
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
      hash = "sha256-lxOFSsFOWyDN1PHh4guzM8wXpkTAHts9rFz+covpMYs=";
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
      hash = "sha256-BNn6Sqs3521ZcqC6dLiAj0HjXckdxPM2L8TUHRtePMI=";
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
      hash = "sha256-3xpcncCWbND6mfkr2+WxN7kSThJeYTyr+W5uziSTIFc=";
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
