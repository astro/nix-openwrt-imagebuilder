# 25.12.7 package feeds for aarch64_generic
{
  sha256sums = {
    hash = "sha256-o0Yxu4QwmX1LMgnaqXIIDzdeITZn5Gp2KzCcse27t5A=";
    name = "aarch64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/base/";
    sourceInfo = {
      hash = "sha256-QisJico0bqwyUIXG7lxo/ZBIE6PxYNsI+hMII/l3e3k=";
      name = "aarch64_generic-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/base/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/luci/";
    sourceInfo = {
      hash = "sha256-orxn7o81fUMISdmWyzRSHIUEiedzCjgkZVN381SSWew=";
      name = "aarch64_generic-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/luci/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/packages/";
    sourceInfo = {
      hash = "sha256-jSSxsJJ3BPUKjgMP25eH3G99+fNKxpoKBsp/NZ5+gtU=";
      name = "aarch64_generic-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/packages/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/routing/";
    sourceInfo = {
      hash = "sha256-grYn8XU9l8sM7Q/E9eQRmrnXkYDfTsz4LoCJ7nj9cbA=";
      name = "aarch64_generic-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/routing/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/telephony/";
    sourceInfo = {
      hash = "sha256-rfpIzKLCAg1pFQ8pk9KNrjuoT5re8JYMB0xvIfly8sA=";
      name = "aarch64_generic-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/telephony/packages.adb";
    };
    packages =
      let
        p = ./aarch64_generic/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
