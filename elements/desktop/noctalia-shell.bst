kind: meson

description: |
  Noctalia Shell v5 (native C++23 / Meson desktop shell from noctalia-dev/noctalia).

sources:
- kind: git_repo
  url: github:noctalia-dev/noctalia.git
  track: "v*.*.*"
  ref: v5.8.0-0-g102ad37c506cfa11607b041bb1f32e9c1cac1b36

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- core/base-platform.bst
- deps/cpp-libs.bst
- deps/libsodium.bst
- deps/libqalculate.bst
- deps/stb.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland-protocols.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxkbcommon.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/glib.bst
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
  filename: components/mesa-headers.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/librsvg.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxml2.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libwebp.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libjxl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libsecret.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/polkit.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pipewire.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wireplumber.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libical.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/sndfile.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/curl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/linux-pam.bst

runtime-depends:
- desktop/umbriel.bst
- deps/cpp-libs.bst
- deps/libsodium.bst
- deps/libqalculate.bst
- desktop/adw-gtk3.bst
- desktop/papirus-icon-theme.bst
- desktop/portals-stack.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libsecret.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/polkit.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pipewire.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wireplumber.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libical.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/sndfile.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libepoxy.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/librsvg.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libwebp.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libjxl.bst

variables:
  meson-local: >-
    -Dcpp_std=c++23
    -Dtests=disabled
    -Dbuildtype=release
