kind: meson

description: |
  Standalone toolkit-free GVfs virtual filesystem backends for Luciole.

sources:
- kind: git_repo
  url: gnome:gvfs.git
  track: 1.56.*
  ref: 1.56.1-0-g77e3a1c9f012

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/glib.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libarchive.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/fuse3.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd.bst
- core/base-platform.bst

runtime-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/glib.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libarchive.bst
- core/base-platform.bst

variables:
  meson-local: >-
    -Dgcr=false
    -Dgoa=false
    -Dgoogle=false
    -Donedrive=false
    -Dbluray=false
    -Ddocumentation=false
    -Dman=false
