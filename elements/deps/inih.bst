kind: meson

description: |
  benhoyt/inih INI parser library required by imv and GameMode.

sources:
- kind: git_repo
  url: github:benhoyt/inih.git
  track: "r*"
  ref: r63-0-g611ab51f8dd7ec583543815b0de693495045fbf8

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- core/base-platform.bst

runtime-depends:
- core/base-platform.bst

variables:
  meson-local: >-
    -Ddistro_install=true
    -Ddefault_library=shared
