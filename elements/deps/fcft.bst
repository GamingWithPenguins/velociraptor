kind: meson

description: |
  Fast font loading and glyph cache library (codeberg:dnkl/fcft) for apps/foot.bst.

sources:
- kind: git_repo
  url: codeberg:dnkl/fcft.git
  track: "3.*"
  ref: 3.3.3-0-g38de2ae450df667ac71ba4811fe535aa1954a217

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- core/base-platform.bst
- deps/tllist.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/fontconfig.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/freetype.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/harfbuzz.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pixman.bst

runtime-depends:
- core/base-platform.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/fontconfig.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/freetype.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/harfbuzz.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pixman.bst

variables:
  meson-local: >-
    -Drun-shaping=disabled
    -Ddocs=disabled
    -Dsvg-backend=nanosvg
    -Dbuildtype=release
