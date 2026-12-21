kind: meson

description: |
  Native C++23 XDG Desktop Portal backend for Noctalia's Umbriel compositor.

sources:
- kind: git_repo
  url: github:noctalia-dev/xdg-desktop-portal-umbriel.git
  track: "v*.*.*"
  ref: v1.1.0-0-gdc36ea11c476aff7d25521b1f33c0f47949fcacf

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- core/base-platform.bst
- desktop/umbriel.bst
- deps/cpp-libs.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/glib.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pipewire.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland-protocols.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libdrm.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/mesa-headers.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cairo.bst

runtime-depends:
- desktop/umbriel.bst
- core/base-platform.bst
- deps/cpp-libs.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/glib.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pipewire.bst

variables:
  meson-local: >-
    -Dcpp_std=c++23
    -Dpicker=true
    -Dtests=false
    -Dbuildtype=release
