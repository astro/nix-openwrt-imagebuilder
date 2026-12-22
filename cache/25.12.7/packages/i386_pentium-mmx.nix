# 25.12.7 package feeds for i386_pentium-mmx
{
  sha256sums = {
    hash = "sha256-1jTDmNgJ+juxkBOeMRwJtrVewEJ1LtDoWfrn3dze2WM=";
    name = "i386_pentium-mmx-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/base/";
    sourceInfo = {
      hash = "sha256-NuEUtcRcMCSWisXHpKhclWrZ9FZSbmDlCunmr5gYwg4=";
      name = "i386_pentium-mmx-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/base/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium-mmx/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/luci/";
    sourceInfo = {
      hash = "sha256-uuJUTYW6GFN8SVbop/4Yd8MdKoXGAD7Ev8YFk+AcSzs=";
      name = "i386_pentium-mmx-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/luci/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium-mmx/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/packages/";
    sourceInfo = {
      hash = "sha256-Sgqvap32iiT8gBhnFHXzLAg+APKqPKz+I7xoY/lZXEg=";
      name = "i386_pentium-mmx-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/packages/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium-mmx/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/routing/";
    sourceInfo = {
      hash = "sha256-OMU1RhVtyefHDGJlogYf2BBHz2Wkhs2a52pBhcg5vEg=";
      name = "i386_pentium-mmx-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/routing/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium-mmx/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/telephony/";
    sourceInfo = {
      hash = "sha256-crGXOOG5Yp5qvUOokNTBnu5ebkM2BBz0hw5i0kb+RxE=";
      name = "i386_pentium-mmx-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/telephony/packages.adb";
    };
    packages =
      let
        p = ./i386_pentium-mmx/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
