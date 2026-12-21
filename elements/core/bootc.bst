kind: manual

description: |
  bootc transactional OCI host manager built via freedesktop-sdk rust.bst + cargo2 (Dakotaraptor pattern).

sources:
- kind: git_repo
  url: github:bootc-dev/bootc.git
  track: v1.*
  ref: v1.17.6-0-gb3bf6d2d29a7cd3bd1f9617b469350cc18015630
- kind: cargo2

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/rust.bst
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-make.bst
- core/base-platform.bst
- deps/system-plumbing.bst

runtime-depends:
- core/kernel.bst
- core/bootloader.bst
- deps/system-plumbing.bst

config:
  build-commands:
  - |
    cargo build --release --offline --bins
  install-commands:
  - |
    make install install-ostree-hooks SKIP_BUILD=1 DISABLE_DOCS=1 DESTDIR="%{install-root}" prefix="%{prefix}"
