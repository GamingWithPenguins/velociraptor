kind: meson

description: |
  Header-only & compiled C++ TOML parser (tomlplusplus) with pkg-config metadata.

sources:
- kind: git_repo
  url: github:marzer/tomlplusplus.git
  track: v3.*
  ref: v3.5.1-0-gefd80e03356af65c7d4e61c56ffb326b34f8d0f4

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- core/base-platform.bst

runtime-depends:
- core/base-platform.bst

variables:
  meson-local: >-
    -Dbuild_tests=false
