# 25.12.7 package feeds for x86_64
{
  sha256sums = {
    hash = "sha256-cMrwJRo42F9jmj3oJwVBBpqg9yhVgFS+9QWIhr9h+sk=";
    name = "x86_64-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/base/";
    sourceInfo = {
      hash = "sha256-AfHpLCHqmJNpgCJpsg1dM7lBKF/lZPeNxCB4XxoZ6T0=";
      name = "x86_64-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/base/packages.adb";
    };
    packages =
      let
        p = ./x86_64/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/luci/";
    sourceInfo = {
      hash = "sha256-hcX9/Dq0xJF5Zkdr79EkjuV7TIVA5gXvmL4LdM9ug2s=";
      name = "x86_64-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/luci/packages.adb";
    };
    packages =
      let
        p = ./x86_64/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/packages/";
    sourceInfo = {
      hash = "sha256-BmrYZaBG1AT0KW1G/4o/5VfQP+OTZKXwSFue/lJBlz8=";
      name = "x86_64-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/packages/packages.adb";
    };
    packages =
      let
        p = ./x86_64/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/routing/";
    sourceInfo = {
      hash = "sha256-7DJpmRCdOTqd7HG7dAaf4G2Qfpj+gTvZHkh5HFrcLzY=";
      name = "x86_64-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/routing/packages.adb";
    };
    packages =
      let
        p = ./x86_64/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/telephony/";
    sourceInfo = {
      hash = "sha256-IRUA7xvPcGzdfU6DpwssHliK8uV2NwTrwtqvWfjn19w=";
      name = "x86_64-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/telephony/packages.adb";
    };
    packages =
      let
        p = ./x86_64/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
