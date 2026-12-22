# 25.12.7 package feeds for i386_pentium4
{
  sha256sums = {
    hash = "sha256-owGCT7cNR+ESIHyChNIxCeic22rBC48ALO5fJJNTPIk=";
    name = "i386_pentium4-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/base/";
    sourceInfo = {
      hash = "sha256-aMIvp2QXA0nbjASEIaHjc6zesVZlCxAp/fer9PhoPI8=";
      name = "i386_pentium4-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/base/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium4/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/luci/";
    sourceInfo = {
      hash = "sha256-+B4/HCq5YBikp0KslPpZxcOVkysbDTvLFjAXkLhLBOo=";
      name = "i386_pentium4-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/luci/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium4/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/packages/";
    sourceInfo = {
      hash = "sha256-Sg/rfG/gSK+q0srVoa6qfVgMofbXcO/LqzmxApQvAaA=";
      name = "i386_pentium4-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/packages/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium4/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/routing/";
    sourceInfo = {
      hash = "sha256-D5731PzcQgtXiQS99EP08ZqazJeElAbsheslBp3PdQI=";
      name = "i386_pentium4-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/routing/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium4/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/telephony/";
    sourceInfo = {
      hash = "sha256-88jw9OmCAiu5a0mlxYuNT83Fb7s7iw68Ljd7ItuV4WU=";
      name = "i386_pentium4-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/telephony/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium4/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
