kind: meson

description: |
  Noctalia Luciole C++23 native Wayland file manager (noctalia-dev/luciole) replacing Nautilus.

sources:
- kind: git_repo
  url: github:noctalia-dev/luciole.git
  track: "v*.*.*"
  ref: v1.2.0-0-g0005e9057087d3924fe3b6f061bb8d81057f8e19

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- core/base-platform.bst
- deps/cpp-libs.bst
- deps/desktop-libs.bst
- deps/stb.bst
- deps/wayland-protocols.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/glib.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxkbcommon.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cairo.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pango.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/freetype.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/fontconfig.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/harfbuzz.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libepoxy.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/librsvg.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/gdk-pixbuf.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libpng.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libwebp.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libjxl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxml2.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libarchive.bst
- junction: junctions/freedesktop-sdk.bst
  filename: bootstrap/xz.bst
- junction: junctions/freedesktop-sdk.bst
  filename: bootstrap/acl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/curl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/mesa-headers.bst

runtime-depends:
- core/base-platform.bst
- deps/cpp-libs.bst
- deps/desktop-libs.bst
- desktop/papirus-icon-theme.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/glib.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxkbcommon.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cairo.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pango.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libepoxy.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/librsvg.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/gdk-pixbuf.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libpng.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libwebp.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libjxl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: bootstrap/acl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/curl.bst

variables:
  meson-local: >-
    -Dcpp_std=c++23
    -Dtests=disabled
    -Dbuildtype=release
    -Dwerror=false
