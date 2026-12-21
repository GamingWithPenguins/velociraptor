kind: manual

description: |
  Header-only stb libraries (<stb/stb_image_resize2.h>, <stb/stb_image_write.h>) required by Noctalia C++ apps.

sources:
- kind: git_repo
  url: github:nothings/stb.git
  track: master
  ref: 21866938dc8288aec83f31bb02e655a0d3847cd7

build-depends:
- core/base-platform.bst

config:
  install-commands:
  - |
    install -Dm644 deprecated/stb_image_resize2.h "%{install-root}%{includedir}/stb/stb_image_resize2.h"
    install -Dm644 stb_image_write.h "%{install-root}%{includedir}/stb/stb_image_write.h"
