kind: manual

description: |
  UEFI bootloader stack (freedesktop-sdk systemd-boot + bootc install config + efibootmgr; zero bootupd/shimx64 dependency).

sources:
- kind: local
  path: files/bootloader/00-defaults.toml
- kind: local
  path: files/bootloader/loader.conf

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd.bst
- deps/efibootmgr.bst
- core/base-platform.bst

runtime-depends:
- core/base-platform.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd.bst
- deps/efibootmgr.bst

config:
  install-commands:
  - |
    EFI_ARCH="x64"
    EFI_SRC="%{indep-libdir}/systemd/boot/efi/systemd-boot${EFI_ARCH}.efi"
    [ -f "${EFI_SRC}" ] || EFI_SRC="%{libdir}/systemd/boot/efi/systemd-boot${EFI_ARCH}.efi"
    [ -f "${EFI_SRC}" ] || { echo "error: systemd-boot EFI binary not found: ${EFI_SRC}" >&2; exit 1; }
    command -v bootctl >/dev/null 2>&1 || { echo "error: bootctl binary not found in components/systemd.bst" >&2; exit 1; }
    install -Dm644 00-defaults.toml "%{install-root}%{indep-libdir}/bootc/install/00-defaults.toml"
    install -Dm644 loader.conf "%{install-root}%{indep-libdir}/bootc/install/systemd-boot/loader.conf"
