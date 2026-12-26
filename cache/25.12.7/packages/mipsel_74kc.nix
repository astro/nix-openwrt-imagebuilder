# 25.12.7 package feeds for mipsel_74kc
{
  sha256sums = {
    hash = "sha256-UxD4Z/pPRG6pNOscgdNhYbnsRaD6/Dn1CZU8qFfhHnk=";
    name = "mipsel_74kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/base/";
    sourceInfo = {
      hash = "sha256-+L8MaRB2tp5rfMlxNOjKp53OFGPg4v6nwEZbefomOa4=";
      name = "mipsel_74kc-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/base/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/luci/";
    sourceInfo = {
      hash = "sha256-pAyIjI2WChxVFvi7VM3A1GVYXqdZ1SPJ0owggUlniOc=";
      name = "mipsel_74kc-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/luci/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/packages/";
    sourceInfo = {
      hash = "sha256-I1RuqpkVNaIoocx9BrpMwji7jB0xLSA6In1yyIhQO/g=";
      name = "mipsel_74kc-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/packages/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/routing/";
    sourceInfo = {
      hash = "sha256-gzFfru27KdTWLM9x6fp4TZAdlqmZ4dBoyys3zSBQnMY=";
      name = "mipsel_74kc-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/routing/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/telephony/";
    sourceInfo = {
      hash = "sha256-J4fkn45PpKe4SaxunYYyqdSVlmpzqY4fWWNfKYoZatQ=";
      name = "mipsel_74kc-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_74kc/telephony/packages.adb";
    };
    packages =
      let
        p = ./mipsel_74kc/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
