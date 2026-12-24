# 25.12.7 package feeds for mips64_octeonplus
{
  sha256sums = {
    hash = "sha256-X+PAQJ7r3QwgFPZ99LHmOcLD6z2V2Ebl56MKBkUEbUE=";
    name = "mips64_octeonplus-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/base/";
    sourceInfo = {
      hash = "sha256-k+NPJ5EP4oqhRW1e70VGXsjb/gYVZDWLQ3maiFrtVUE=";
      name = "mips64_octeonplus-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/base/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/luci/";
    sourceInfo = {
      hash = "sha256-TE1pig9f1/C/FEIuf8dDA8Nl7rN+2kOf2YlnGgdpsg4=";
      name = "mips64_octeonplus-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/luci/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/packages/";
    sourceInfo = {
      hash = "sha256-N7n7fF/S/qHvmP+c5hKzMIKR2zZds5AbFyHl2k8JmVk=";
      name = "mips64_octeonplus-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/packages/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/routing/";
    sourceInfo = {
      hash = "sha256-U3jGSW+mL0mRhVp9SV+VvM5dkLKdzeYlLBeP0GPJ76c=";
      name = "mips64_octeonplus-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/routing/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/telephony/";
    sourceInfo = {
      hash = "sha256-GdG+IjYhT0Ihimw6+KVIh7R4lQ8Uzu8p9IgjfrV7yVg=";
      name = "mips64_octeonplus-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/mips64_octeonplus/telephony/packages.adb";
    };
    packages =
      let
        p = ./mips64_octeonplus/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
