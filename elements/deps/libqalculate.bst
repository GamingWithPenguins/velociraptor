kind: autotools

description: |
  Multi-purpose calculator library (libqalculate) required by Noctalia Shell v5.

sources:
- kind: git_repo
  url: github:Qalculate/libqalculate.git
  track: v5.*
  ref: v5.9.0-0-gc161135eacc132a2874667ccfc26e0e7ba0e0352

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-autotools.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/gmp.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/mpfr.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/icu.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxml2.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/curl.bst
- core/base-platform.bst

runtime-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/gmp.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/mpfr.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/icu.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libxml2.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/curl.bst
- core/base-platform.bst

variables:
  conf-local: >-
    --without-readline
