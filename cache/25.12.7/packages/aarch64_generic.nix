# 25.12.7 package feeds for aarch64_generic
{
  sha256sums = {
    hash = "sha256-e6zj+Pa9zoZn3YxRoosqxjFIQe+7KdI47JhHVKYa47I=";
    name = "aarch64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/aarch64_generic/base/";
    sourceInfo = {
      hash = "sha256-0L3SuPgzfyofmKCjFW0CKVGHnppLtyK4WSEov0vluig=";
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
      hash = "sha256-KCB74l2S9KxjsSUE2SVjgADzKGsJmNlq10SkKcyGZkc=";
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
      hash = "sha256-pZfGvVPhJJersZOS1uUg8jA28yfRzRvQYCKL4Vw/Og0=";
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
      hash = "sha256-eLLLqhbGymWQmkpAHzybw0ZbCQJ5bLzz8+VXGXXR3Tw=";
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
      hash = "sha256-ahQdHA4NbsSl3qDW7DpeJBkaFTTTnKV0AEslZ/1N6t8=";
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
