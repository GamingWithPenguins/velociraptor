kind: meson

description: |
  wlroots 0.20.x Wayland compositor library required by Umbriel + umbrielfx and Noctalia Greeter.

sources:
- kind: git_repo
  url: freedesktop:wlroots/wlroots.git
  track: "0.20.*"
  ref: 0.20.3-0-g4748d7d6088bf598e8f0858f128b9d2c99f3f6e0
- kind: patch
  path: patches/common/wlroots-umbriel-quirks.patch

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland-protocols.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/mesa-headers.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/dummy-gbm.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pixman.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libdrm.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/hwdata.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libdisplay-info.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libinput.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxkbcommon.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/lcms.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/xorg-lib-xcb.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/xcb-util-wm.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libseat.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd-libs.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/vulkan-headers.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/vulkan-icd-loader.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/glslang.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/xwayland.bst

runtime-depends:
- core/base-platform.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/dummy-gbm.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libglvnd.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pixman.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libdrm.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/hwdata.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libdisplay-info.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libinput.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxkbcommon.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/lcms.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/xorg-lib-xcb.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/xcb-util-wm.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libseat.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd-libs.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/vulkan-icd-loader.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/xwayland.bst

variables:
  meson-local: >-
    -Dexamples=false
    -Dxwayland=enabled
    -Dbackends=drm,libinput
