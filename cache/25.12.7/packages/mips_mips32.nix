# 25.12.7 package feeds for mips_mips32
{
  sha256sums = {
    hash = "sha256-glLIRM8HraHpXRFWD42sPy/HNIXNzhxh3z0LJFP7+zo=";
    name = "mips_mips32-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/base/";
    sourceInfo = {
      hash = "sha256-IJvYgaWHQ2lNBQSxydVcHjggTqeygQvYK6jViYK8TsM=";
      name = "mips_mips32-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/base/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/luci/";
    sourceInfo = {
      hash = "sha256-MFMgNTl5fC/zLGfuELZyAK1kiqJYgjZD4v8ptCDCZuE=";
      name = "mips_mips32-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/luci/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/packages/";
    sourceInfo = {
      hash = "sha256-aMPn+6Us8T/FKpF6q7F1ptwDqJMed4ClJlHNUAinuOQ=";
      name = "mips_mips32-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/packages/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/routing/";
    sourceInfo = {
      hash = "sha256-B1rJdjcYYiC/FZr+i+av8uouhHgP1EJbzcgJ5Lp/i3g=";
      name = "mips_mips32-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/routing/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/telephony/";
    sourceInfo = {
      hash = "sha256-STjG/vArFvnGFJqwPdzKcb3puRVydOwzg1/2KQewwlM=";
      name = "mips_mips32-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/telephony/packages.adb";
    };
    packages =
      let
        p = ./mips_mips32/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
