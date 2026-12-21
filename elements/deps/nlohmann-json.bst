kind: cmake

description: |
  JSON for Modern C++ (nlohmann/json) header & pkg-config/CMake package.

sources:
- kind: git_repo
  url: github:nlohmann/json.git
  track: v3.*
  ref: v3.12.0-0-g55f93686c01528224f448c19128836e7df245f72

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-cmake.bst
- core/base-platform.bst

runtime-depends:
- core/base-platform.bst

variables:
  cmake-local: >-
    -DJSON_BuildTests=OFF
