kind: meson

description: |
  Feral Interactive GameMode daemon and runtime preload library.

sources:
- kind: git_repo
  url: github:FeralInteractive/gamemode.git
  track: 1.8.*
  ref: 1.8.2-0-g39c8e1a2b407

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
