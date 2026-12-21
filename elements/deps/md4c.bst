kind: cmake

description: |
  Fast C Markdown parser (md4c) required by Noctalia Shell v5.

sources:
- kind: git_repo
  url: github:mity/md4c.git
  track: release-0.5.*
  ref: release-0.5.3-0-g472c417005c2c71b8617de4f7b8d6b30411d78f4

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-cmake.bst
- core/base-platform.bst

runtime-depends:
- core/base-platform.bst

variables:
  cmake-local: >-
    -DBUILD_MD2HTML_EXECUTABLE=OFF
