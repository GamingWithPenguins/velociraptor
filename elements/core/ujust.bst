kind: manual

description: |
  End-user just/ujust command runner and curated maintenance recipes for velociraptor.

sources:
- kind: git_repo
  url: github:casey/just.git
  track: "1.*"
  ref: 1.60.0-0-gdebd90f78f42da6b74bfd405435ed4c9fe5d84dd
- kind: cargo2
- kind: local
  path: files/ujust/ujust
- kind: local
  path: files/ujust/10-system.just

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/rust.bst
- core/base-platform.bst

runtime-depends:
- core/base-platform.bst

config:
  build-commands:
  - |
    cargo build --release --offline --bin just
  install-commands:
  - |
    install -Dm755 target/release/just "%{install-root}%{bindir}/just"
    install -Dm755 ujust "%{install-root}%{bindir}/ujust"
    install -Dm644 10-system.just "%{install-root}%{datadir}/velociraptor/just/10-system.just"
