# 25.12.7 package feeds for i386_pentium4
{
  sha256sums = {
    hash = "sha256-au+E7kW0AXo1pzFh94t3TvHxxl8tLWM+VLU41efzLU0=";
    name = "i386_pentium4-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/i386_pentium4/base/";
    sourceInfo = {
      hash = "sha256-W7q7QVUj2R+TCM8U+zNMrATirxZsIFveTZ+LWI0WY0Q=";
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
      hash = "sha256-DyrougOfUPDWefv1pDPKsuibjDEjG/Ve4goWyRqpSNI=";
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
      hash = "sha256-hQryddXEMEvNS/RHj8MjJmOJiXQH7b435FMpj/361Qk=";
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
      hash = "sha256-kk6dX8V98PPc6vOyeLm4XXqC3xveTes+KY5yO6djJbE=";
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
      hash = "sha256-04lLOVNg9Gm6uBAGxHJ6LK1sc+ZgyMdsgHRU+AWooR0=";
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
