kind: manual

description: |
  adw-gtk3 & adw-gtk3-dark GTK3 port of libadwaita, retained as Noctalia's dynamic GTK target.

sources:
- kind: tar
  url: github:lassekongo83/adw-gtk3/releases/download/v6.5/adw-gtk3v6.5.tar.xz
  ref: a81780fadfc432be0fc3d89c4ebb41aa28e4f032d42c36f9789c57dd10cfa41c
  base-dir: ""

build-depends:
- core/base-platform.bst

runtime-depends:
- deps/desktop-libs.bst

config:
  install-commands:
  - |
    mkdir -p "%{install-root}%{datadir}/themes"
    cp -a adw-gtk3 adw-gtk3-dark "%{install-root}%{datadir}/themes/"
