kind: autotools

description: |
  C/C++ Sass compiler library (libsass) required by sassc.

sources:
- kind: git_repo
  url: github:sass/libsass.git
  track: 3.6.*
  ref: 3.6.6-0-g41d2e8b0a512

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-autotools.bst
- core/base-platform.bst

runtime-depends:
- core/base-platform.bst
