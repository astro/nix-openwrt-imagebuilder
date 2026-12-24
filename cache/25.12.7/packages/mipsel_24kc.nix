# 25.12.7 package feeds for mipsel_24kc
{
  sha256sums = {
    hash = "sha256-pVCkziJD9pNYR3hRP3KSuZNmrwkJEAn/oPLAjVZXnw8=";
    name = "mipsel_24kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/base/";
    sourceInfo = {
      hash = "sha256-wPFdaUQERUcoKecWTOavTQygjH+y0ate615S9L8t2Hg=";
      name = "mipsel_24kc-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/base/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/luci/";
    sourceInfo = {
      hash = "sha256-Qw+eaW4O+7jnhi7/5tfcDyS+PT+GQAF0xGotgKvkIa8=";
      name = "mipsel_24kc-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/luci/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/packages/";
    sourceInfo = {
      hash = "sha256-Hv748F4+CxR69iPLoaStGAsI0zJr99qdk5HS6BwrvKY=";
      name = "mipsel_24kc-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/packages/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/routing/";
    sourceInfo = {
      hash = "sha256-Li4efvZXyOAG8FMIs/KXPjf+S4hWLzcjwqNg8Keci/E=";
      name = "mipsel_24kc-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/routing/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/telephony/";
    sourceInfo = {
      hash = "sha256-MC3QCEAdCMLk3E2w3q00FcUC7Fn4ew2KPqYrlSgxj8Y=";
      name = "mipsel_24kc-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mipsel_24kc/telephony/packages.adb";
    };
    packages =
      let
        p = ./mipsel_24kc/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
