kind: autotools

description: |
  Modern cryptographic library (libsodium) required by Noctalia Shell v5.

sources:
- kind: git_repo
  url: github:jedisct1/libsodium.git
  track: "*-RELEASE"
  ref: 1.0.22-RELEASE-0-g77e1ce5d6dee871c49ef211222ba18ef0c486bda

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-autotools.bst
- core/base-platform.bst

runtime-depends:
- core/base-platform.bst

variables:
  autogen: "%{conf-root}/autogen.sh -s -b"
