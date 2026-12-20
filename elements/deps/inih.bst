kind: meson

description: |
  benhoyt/inih INI parser library required by imv and GameMode.

sources:
- kind: git_repo
  url: github:benhoyt/inih.git
  track: r58
  ref: r58-0-g18c2a9e0f411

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
