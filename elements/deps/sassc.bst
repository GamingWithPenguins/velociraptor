kind: autotools

description: |
  sassc CLI compiler linked against deps/libsass.bst for adw-gtk3 stylesheet builds.

sources:
- kind: git_repo
  url: github:sass/sassc.git
  track: 3.6.*
  ref: 3.6.2-0-g66f0ef37e7f0ad3a65d2f481eff09d09408f42d0

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-autotools.bst
- deps/libsass.bst
- core/base-platform.bst

runtime-depends:
- deps/libsass.bst
- core/base-platform.bst

environment:
  SASSC_VERSION: "3.6.2"
