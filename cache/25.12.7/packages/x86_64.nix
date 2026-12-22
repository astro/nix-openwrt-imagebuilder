# 25.12.7 package feeds for x86_64
{
  sha256sums = {
    hash = "sha256-x2c0ZjPNIJr5k78egK8bJ5cmDqsxwPsf3VesHlPW4Oo=";
    name = "x86_64-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/x86_64/base/";
    sourceInfo = {
      hash = "sha256-5T82lDS2oYCVrO/lD1mTmTga3MN3OeGgCRDkSzFlQy4=";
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
      hash = "sha256-lilKwvZHF4HpiN03mSMOXgtNsX83/RJK3LVRUFobSu4=";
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
      hash = "sha256-rp92+3dzwbQ2yqse6SunwYNEXRCq48x9fVt9qdX39h4=";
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
      hash = "sha256-DmS/uKoEjFZIwBHvQ2f/L7ktpaTGOBP7pj1kWN9zemk=";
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
      hash = "sha256-snd9WTX6xFdSFk5PQMSgFep6cjSr+E1a5UsKlD85Zxg=";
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
