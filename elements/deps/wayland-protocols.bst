kind: meson

description: |
  Upstream wayland-protocols (>= 1.49) for apps/luciole.bst.

sources:
- kind: git_repo
  url: freedesktop:wayland/wayland-protocols.git
  track: "1.*"
  ref: 1.50-0-g3eab2dccf4bfdd85c16d312a6c8c8fbc2a6e73a8

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst

runtime-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/wayland.bst

variables:
  meson-local: >-
    -Dtests=false
