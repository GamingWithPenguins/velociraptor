kind: meson

description: |
  Noctalia Umbriel Wayland compositor (C++23 / Meson / wlroots 0.20 / in-tree umbrielfx).

sources:
- kind: git_repo
  url: github:noctalia-dev/umbriel.git
  track: "v*.*.*"
  ref: v1.1.0-0-g612abd99c7713c36c07567bd1126533b5c75dc48

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- core/base-platform.bst
- desktop/wlroots.bst
- deps/cpp-libs.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland-protocols.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libinput.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libei.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libdrm.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libdisplay-info.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/lcms.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxkbcommon.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/xorg-lib-xcb.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/xcb-util-wm.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd-libs.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cairo.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pango.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pixman.bst

runtime-depends:
- desktop/wlroots.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libei.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libdisplay-info.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/lcms.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/xcb-util-wm.bst
- desktop/xwayland-satellite.bst

variables:
  meson-local: >-
    -Dcpp_std=c++23
    -Dinit=systemd
    -Dtests=disabled
    -Dbuildtype=release
