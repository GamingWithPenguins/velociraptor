kind: meson

description: |
  imv fast Wayland-native image viewer (~exec64/imv) for tiling Wayland compositors.

sources:
- kind: git_repo
  url: srht:~exec64/imv
  track: "v5.*"
  ref: v5.0.1-0-gbdec0e527be289e08c3a70c8719a85994d26bd4d

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- core/base-platform.bst
- deps/desktop-libs.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/icu.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland-protocols.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxkbcommon.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cairo.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pango.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/librsvg.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libwebp.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libpng.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/jpeg.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/mesa-headers.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libglvnd.bst

runtime-depends:
- core/base-platform.bst
- deps/desktop-libs.bst
- desktop/papirus-icon-theme.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/icu.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/librsvg.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libwebp.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libpng.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/jpeg.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libglvnd.bst

variables:
  meson-local: >-
    -Dwindows=wayland
    -Dlibrsvg=enabled
    -Dlibpng=enabled
    -Dlibjpeg=enabled
    -Dlibwebp=enabled
    -Dman=disabled
    -Dtest=disabled
