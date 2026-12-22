kind: meson

description: |
  Typed linked list header library (codeberg:dnkl/tllist) for fcft and foot.

sources:
- kind: git_repo
  url: codeberg:dnkl/tllist.git
  track: "1.*"
  ref: 1.1.0-0-g8dcb0725c73eee9e350f41a921faf0bcd2ab9920

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- core/base-platform.bst

variables:
  meson-local: -Dbuildtype=release
