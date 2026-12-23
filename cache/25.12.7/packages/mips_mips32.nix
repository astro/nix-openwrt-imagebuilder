# 25.12.7 package feeds for mips_mips32
{
  sha256sums = {
    hash = "sha256-1YSusl2/b2lLmnxy9AFwLZTG9837vmRPBpIZZ3QDczQ=";
    name = "mips_mips32-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_mips32/base/";
    sourceInfo = {
      hash = "sha256-kT8iTv7r8bSuTJtL5zPn/hqJL0dy8E4A8uZOpCIQ3yo=";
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
      hash = "sha256-R39JSkrq8/aeuGIxU6uoEIuQQ/JG73avWsMgpvkk554=";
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
      hash = "sha256-g1/Le4NTPs+IjCCauiPEXG/MNFQNhW6YTnF9a+OfS5c=";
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
      hash = "sha256-PAX0ZvpdDfDz3Srv0LpZk+aTmR1liRLW57GE66QOyrs=";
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
      hash = "sha256-Y8R12jpza/Sgr9T22nJ8M2z1P9IL+hTZCMUm8NUrqmw=";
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
