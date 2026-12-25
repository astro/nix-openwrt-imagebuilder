# 25.12.7 package feeds for x86_64
{
  sha256sums = {
    hash = "sha256-hOzKcUvpasjOFCtZR17H81pbperruGZEes7UCicE1xo=";
    name = "x86_64-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/base/";
    sourceInfo = {
      hash = "sha256-puNHJA+Gh7iuJZLK1i7euzlzgUGT6W3kArkT2856qrw=";
      name = "x86_64-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/base/packages.adb";
    };
    packages =
      let
        p = ./x86_64/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/luci/";
    sourceInfo = {
      hash = "sha256-TsR2rCgBoEtiaELx2PDLk1zzwr0BqtMt57C8i4RAJsc=";
      name = "x86_64-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/luci/packages.adb";
    };
    packages =
      let
        p = ./x86_64/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/packages/";
    sourceInfo = {
      hash = "sha256-RR8tZs1DQ2bTBhJxUKdPdalk1w8/TS6odkhSeaTVWg4=";
      name = "x86_64-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/packages/packages.adb";
    };
    packages =
      let
        p = ./x86_64/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/routing/";
    sourceInfo = {
      hash = "sha256-y+tW4qGqTjnV1CUV8vlnB/dvvFTD5hB1fot7NghRHgg=";
      name = "x86_64-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/routing/packages.adb";
    };
    packages =
      let
        p = ./x86_64/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/telephony/";
    sourceInfo = {
      hash = "sha256-zrNcBOFADqW+Ip/Cg7/vb5zvwJnN7snIOjGFbfdEnkA=";
      name = "x86_64-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/telephony/packages.adb";
    };
    packages =
      let
        p = ./x86_64/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
