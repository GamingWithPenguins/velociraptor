kind: meson

description: |
  Standalone toolkit-free GVfs virtual filesystem backends for Luciole.

sources:
- kind: git_repo
  url: gnome:gvfs.git
  track: 1.56.*
  ref: 1.56.3-0-g6693c8b16f98b6d2711f6b3666433b0234db6302

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/glib.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/gsettings-desktop-schemas.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/dbus.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libarchive.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/fuse3.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd-libs.bst
- core/base-platform.bst

runtime-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/glib.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/gsettings-desktop-schemas.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libarchive.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/fuse3.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd-libs.bst
- core/base-platform.bst

variables:
  meson-local: >-
    -Dadmin=false
    -Dafc=false
    -Dafp=false
    -Darchive=true
    -Dbluray=false
    -Dcdda=false
    -Ddnssd=false
    -Dfuse=true
    -Dgcr=false
    -Dgcrypt=false
    -Dgoa=false
    -Dgoogle=false
    -Dgphoto2=false
    -Dgudev=false
    -Dhttp=false
    -Dkeyring=false
    -Dlibusb=false
    -Dlogind=true
    -Dman=false
    -Dmtp=false
    -Dnfs=false
    -Donedrive=false
    -Dsftp=false
    -Dsmb=false
    -Dudisks2=false
    -Dwsdd=false
