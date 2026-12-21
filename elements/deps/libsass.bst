kind: autotools

description: |
  C/C++ Sass compiler library (libsass) required by sassc.

sources:
- kind: git_repo
  url: github:sass/libsass.git
  track: 3.6.*
  ref: 3.6.6-0-g7037f03fabeb2b18b5efa84403f5a6d7a990f460

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-autotools.bst
- core/base-platform.bst

runtime-depends:
- core/base-platform.bst

environment:
  LIBSASS_VERSION: "3.6.6"
