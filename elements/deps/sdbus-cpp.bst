kind: cmake

description: |
  High-level C++ D-Bus library (sdbus-cpp) + xml2cpp codegen for Noctalia v5 and Umbriel portal.

sources:
- kind: git_repo
  url: github:Kistler-Group/sdbus-cpp.git
  track: v2.*
  ref: v2.4.0-0-g83c6786e843795bef1667c178fd387cdafbc5d84

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-cmake.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd.bst
- core/base-platform.bst

runtime-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd.bst
- core/base-platform.bst

variables:
  cmake-local: >-
    -DSDBUSCPP_BUILD_CODEGEN=ON
    -DCMAKE_CXX_STANDARD=20
