kind: meson

description: |
  foot fast, lightweight Wayland-native terminal emulator (codeberg:dnkl/foot) built in pure C11 + Meson.

sources:
- kind: git_repo
  url: codeberg:dnkl/foot.git
  track: "1.*"
  ref: 1.29.0-0-gda1a14a4ebe8154ef3609ef5faf69bad4888fba9

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- core/base-platform.bst
- deps/tllist.bst
- deps/fcft.bst
- deps/wayland-protocols.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxkbcommon.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pixman.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/fontconfig.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/python3.bst
- junction: junctions/freedesktop-sdk.bst
  filename: bootstrap/ncurses.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd.bst

runtime-depends:
- core/base-platform.bst
- deps/fcft.bst
- desktop/papirus-icon-theme.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxkbcommon.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pixman.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/fontconfig.bst

variables:
  meson-local: >-
    -Ddocs=disabled
    -Dgrapheme-clustering=disabled
    -Dtests=false
    -Dutmp-backend=none
    -Dterminfo=enabled
    -Dsystemd-units-dir=%{indep-libdir}/systemd/user
    -Dbuildtype=release
