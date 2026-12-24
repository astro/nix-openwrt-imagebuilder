# 25.12.7 package feeds for i386_pentium-mmx
{
  sha256sums = {
    hash = "sha256-dBCe7lOBArNjkrvtZgc6twZS49UXlcZjh2hco8J9B5c=";
    name = "i386_pentium-mmx-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/base/";
    sourceInfo = {
      hash = "sha256-1PY6YH00VmuEK2PZJlJbJ2DFEhD/VGzZWny+F5Em9LY=";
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
      hash = "sha256-BXKwkNqFz3Dq0lhyRJsA5l4Sb5BWczQd1e3sGEuvOH8=";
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
      hash = "sha256-1hKV6jJ2Op+2cWY2KBSCdPwVm7SD1Pk7nTrXUaxQnSY=";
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
      hash = "sha256-PrdDCU4ssfMcLux7a7gA9JZHNyfb1sNfrXs8FzJdIHU=";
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
      hash = "sha256-xSRobAlN+wav694o0uVyYsC1sxLoZyTOod6RObrSHTA=";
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
