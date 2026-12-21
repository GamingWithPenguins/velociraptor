kind: meson

description: |
  Feral Interactive GameMode daemon and runtime preload library.

sources:
- kind: git_repo
  url: github:FeralInteractive/gamemode.git
  track: 1.8.*
  ref: 1.8.2-0-gc54d6d4243b0dd0afcb49f2c9836d432da171a2b

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- deps/inih.bst
- core/base-platform.bst

runtime-depends:
- deps/inih.bst
- core/base-platform.bst

variables:
  meson-local: >-
    -Dwith-sd-bus-provider=systemd
    -Dwith-examples=false
