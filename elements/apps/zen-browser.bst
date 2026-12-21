kind: manual

description: |
  Zen Browser installed directly into /usr/lib/zen-browser with Noctalia CSS template support.

sources:
- kind: tar
  url: zen:1.27.1b/zen.linux-x86_64.tar.xz
  ref: 5191e6107b8bd476addcc1e0997a35f4eb9092a106761578c32f75b9f58a25a9

build-depends:
- core/base-platform.bst

runtime-depends:
- core/base-platform.bst
- desktop/papirus-icon-theme.bst
- desktop/portals-stack.bst

config:
  install-commands:
  - |
    mkdir -p "%{install-root}%{libdir}/zen-browser" "%{install-root}%{bindir}"
    cp -a . "%{install-root}%{libdir}/zen-browser/"
    ln -s "%{libdir}/zen-browser/zen" "%{install-root}%{bindir}/zen-browser"
