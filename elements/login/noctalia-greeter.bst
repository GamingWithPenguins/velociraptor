kind: meson

description: |
  Noctalia Greeter (C++20 client + wlroots 0.20 session) targeting greetd + Umbriel.

sources:
- kind: git_repo
  url: github:noctalia-dev/noctalia-greeter.git
  track: "v*.*.*"
  ref: v1.7.3-0-g559bb9691e0ead9fecc19a7e6bc3dcb176ee10bf

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- core/base-platform.bst
- desktop/wlroots.bst
- deps/cpp-libs.bst
- deps/stb.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/glib.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cairo.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pango.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/librsvg.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxml2.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libwebp.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libjxl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libinput.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland-protocols.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxkbcommon.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libepoxy.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/freetype.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/fontconfig.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/mesa-headers.bst

runtime-depends:
- login/greetd.bst
- desktop/umbriel.bst
- deps/cpp-libs.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libepoxy.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/freetype.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/fontconfig.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libjxl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libwebp.bst

variables:
  meson-local: >-
    -Dcpp_std=c++20
    -Dbuildtype=release
