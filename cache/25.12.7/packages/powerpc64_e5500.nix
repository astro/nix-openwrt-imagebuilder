# 25.12.7 package feeds for powerpc64_e5500
{
  sha256sums = {
    hash = "sha256-mXwGVvg7m5E1bJDXAaJUAWKKxMhGr4g0JjN9EVWIfS0=";
    name = "powerpc64_e5500-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/base/";
    sourceInfo = {
      hash = "sha256-KrDk+jHMkubUGmuV/TZV0wNdvjhwyMdmn44rpWKW4dk=";
      name = "powerpc64_e5500-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/base/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/luci/";
    sourceInfo = {
      hash = "sha256-L9RQXmbaFPbQsCZMgsHUGVC6BAny9hJ0/Rbwdhgl+ao=";
      name = "powerpc64_e5500-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/luci/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/packages/";
    sourceInfo = {
      hash = "sha256-3eZQquFVmeJTzsI2gFfTJUEkOCTTYL/iSYTNLE36Jnw=";
      name = "powerpc64_e5500-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/packages/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/routing/";
    sourceInfo = {
      hash = "sha256-Y4ZKTbYV2mgiPX9z6lTfa+DGJm/lbARBS6+NrrJVbck=";
      name = "powerpc64_e5500-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/routing/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/telephony/";
    sourceInfo = {
      hash = "sha256-g5aRb9oR06ylJgfWiGP1yvsF0ZaZSQ/ggQTnbfRmtuQ=";
      name = "powerpc64_e5500-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/powerpc64_e5500/telephony/packages.adb";
    };
    packages =
      let
        p = ./powerpc64_e5500/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
