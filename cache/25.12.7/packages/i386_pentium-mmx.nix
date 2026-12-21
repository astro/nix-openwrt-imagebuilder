# 25.12.7 package feeds for i386_pentium-mmx
{
  sha256sums = {
    hash = "sha256-Xk2b/zHyuKY+As7xkhc9G0xKC8IVYPRxtV0o1E6CSDE=";
    name = "i386_pentium-mmx-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium-mmx/base/";
    sourceInfo = {
      hash = "sha256-20S8ddDg7wJfFkrBcjoiOunyD0IVi1/x/XDmautjVz0=";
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
      hash = "sha256-txtXAn0ZHpWEGdx0s13ueIMQ73U8/MD3h0Xfuh8BpxA=";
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
      hash = "sha256-5mpG7Nu+7FY9sKGbrYMrA0QUTT3X/XanbiSqk41PyRQ=";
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
      hash = "sha256-S30wD8hYb+SGiRTX84UgoYt9BzSqAWSZpyNCVXKRPKY=";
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
      hash = "sha256-fjUej6zJPQB0KlfiBmvj4AyRIbMuvoZIB0QLxwxpdwY=";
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
