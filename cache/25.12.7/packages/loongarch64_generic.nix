# 25.12.7 package feeds for loongarch64_generic
{
  sha256sums = {
    hash = "sha256-vJ/FLkm0G6lSxbq4zl+x+zqY7zdXQyNJUWGNtYgUv00=";
    name = "loongarch64_generic-sha256sums";
    url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/sha256sums";
  };
  feeds."base" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/base/";
    sourceInfo = {
      hash = "sha256-v9vykyHEnsbxEtr5a02cPVJB5AyqA+3ubh7Q25PdmE0=";
      name = "loongarch64_generic-base-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/base/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/base.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."luci" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/luci/";
    sourceInfo = {
      hash = "sha256-UFsw4fGswh6BIbVYjKe3W5oZ6hFVZYDZK9PjW76fpZk=";
      name = "loongarch64_generic-luci-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/luci/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/luci.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."packages" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/packages/";
    sourceInfo = {
      hash = "sha256-7oYcakA9FJ7uANia9YcP82Ihq2QqwWILrW+IV4JonkM=";
      name = "loongarch64_generic-packages-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/packages/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."routing" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/routing/";
    sourceInfo = {
      hash = "sha256-QuwIOAO1AMJsfTLabawoA6UdKF3H4ZvfkMnnEU0na9c=";
      name = "loongarch64_generic-routing-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/routing/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/routing.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  feeds."telephony" = {
    baseUrl = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/telephony/";
    sourceInfo = {
      hash = "sha256-3gANf5sso/UX59yNMW4uTrJIThU3ROn/vNOUlqLRr84=";
      name = "loongarch64_generic-telephony-packages.adb";
      url = "https://downloads.openwrt.org/releases/25.12.7/packages/loongarch64_generic/telephony/packages.adb";
    };
    packages =
      let
        p = ./loongarch64_generic/telephony.nix;
      in
      if builtins.pathExists p then import p else null;
  };
}
