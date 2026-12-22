# 25.12.7 package feeds for mips_24kc
{
  sha256sums = {
    hash = "sha256-EzQxFaU0ndm5wDB8YWDKIU8MgfLcZz97CBKA8GulEnQ=";
    name = "mips_24kc-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/base/";
    sourceInfo = {
      hash = "sha256-GU1kbOKYUBH6mR2DEWXpvVOryPnIDRoUE7T5TtoPeD4=";
      name = "mips_24kc-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/base/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/luci/";
    sourceInfo = {
      hash = "sha256-COKSjrdV8ei+X72NE06IgSyJH/5hB6V/pcGNdP2cRLg=";
      name = "mips_24kc-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/luci/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/packages/";
    sourceInfo = {
      hash = "sha256-oiUnBGzNJ/ZHSv8Wqhs1kK+DQcVsbh6hVKqJ8vqhwM0=";
      name = "mips_24kc-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/packages/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/routing/";
    sourceInfo = {
      hash = "sha256-U33MDsGh82eb5HmekQFcebPbYt3zpTIDZ9JayQbD210=";
      name = "mips_24kc-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/routing/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/telephony/";
    sourceInfo = {
      hash = "sha256-lUuSdwx8/D9UDdwVi5N6gSkgMhI4vhz8pILAD317I6g=";
      name = "mips_24kc-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips_24kc/telephony/packages.adb";
    };
    packages =
      let
        p = ./mips_24kc/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
