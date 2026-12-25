kind: manual

description: |
  velociraptor Plymouth boot splash theme and daemon configuration (using the feathered velociraptor logo).

sources:
- kind: local
  path: files/plymouth/velociraptor-logo.png
- kind: local
  path: files/plymouth/velociraptor.plymouth
- kind: local
  path: files/plymouth/plymouthd.conf

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/runtime-minimal.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/plymouth.bst

runtime-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/runtime-minimal.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/plymouth.bst

config:
  install-commands:
  - |
    THEME_DIR="%{install-root}%{datadir}/plymouth/themes/velociraptor"
    mkdir -p "${THEME_DIR}"
    if [ -d "%{datadir}/plymouth/themes/spinner" ]; then
      cp -a "%{datadir}/plymouth/themes/spinner/." "${THEME_DIR}/"
      rm -f "${THEME_DIR}/spinner.plymouth" "${THEME_DIR}/watermark.png"
    fi
    install -Dm644 velociraptor-logo.png "${THEME_DIR}/watermark.png"
    install -Dm644 velociraptor-logo.png "%{install-root}%{datadir}/pixmaps/velociraptor-logo.png"
    install -Dm644 velociraptor.plymouth "${THEME_DIR}/velociraptor.plymouth"
    install -Dm644 plymouthd.conf "%{install-root}%{sysconfdir}/plymouth/plymouthd.conf"
