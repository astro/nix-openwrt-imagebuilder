# 25.12.7 package feeds for i386_pentium-mmx
{
  sha256sums = {
    hash = "sha256-pdZK4qHj5F2QhQy9fJPJuGp/wtYTMFPljPQVi0eTTNQ=";
    name = "i386_pentium-mmx-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/base/";
    sourceInfo = {
      hash = "sha256-Lb0WuM3WsLObYI1sx9aq0+69mo79/PR6b8JDAhPEC8c=";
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
      hash = "sha256-EwCNQ2gFy+RtZG1LHsaJLgWXGUGaKh/FXms/gV87yfo=";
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
      hash = "sha256-zoKMWaK5SJuWSc9NUAY+16lnAdPbNgC0/a4+X7S+rV8=";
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
      hash = "sha256-0fLZZe+WKchQRl+UxqQVLLpcAXxD06MPP/oJBoVaQ1Y=";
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
      hash = "sha256-Yx9qYP3EBnpkjfzjF+vl6opaEGrH74+r3V47gSDwOZk=";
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
