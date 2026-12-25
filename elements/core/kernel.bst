kind: manual

description: |
  Open Gaming Collective (OGC) Linux kernel.

sources:
- kind: git_repo
  url: github:OpenGamingCollective/linux.git
  track: ogc-7.3.y
  ref: v7.3.9-ogc2-0-g108021c9c8854664cea8dc7617c4f23dedcc39b3
- kind: patch
  path: patches/linux/0001-velociraptor-desktop-preempt-ntsync.patch
- kind: local
  path: files/kernel/velociraptor-x86_64.config
- kind: local
  path: files/kernel/10-velociraptor-bootc.conf

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-make.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/bc.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/bison.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/flex.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/kmod.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/dracut.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cryptsetup.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/lvm2.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd-ukify.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/openssl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/elfutils.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/perl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/zstd.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cpio.bst
- core/base-platform.bst
- core/plymouth.bst

runtime-depends:
- core/base-platform.bst
- core/plymouth.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/linux-firmware.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/kmod.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/dracut.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cryptsetup.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/lvm2.bst

config:
  build-commands:
  - |
    make defconfig
    ARCH=x86_64 scripts/kconfig/merge_config.sh -m .config "%{build-root}/velociraptor-x86_64.config"
    make olddefconfig
    make -j"${JOBS:-${MAXJOBS:-2}}" bzImage modules
  install-commands:
  - |
    KVER=$(make -s kernelrelease)
    install -Dm644 arch/x86/boot/bzImage "%{install-root}%{indep-libdir}/modules/${KVER}/vmlinuz"
    install -Dm644 "%{build-root}/10-velociraptor-bootc.conf" "%{install-root}%{indep-libdir}/dracut/dracut.conf.d/10-velociraptor-bootc.conf"
    make INSTALL_MOD_PATH="%{install-root}%{prefix}" modules_install
  - |
    export PATH="/usr/bin:/bin:/usr/sbin:/sbin:${PATH}"
    export PLYMOUTH_LOGO_FILE="%{datadir}/pixmaps/velociraptor-logo.png"
    KVER=$(make -s kernelrelease)
    DRACUT_TMP="%{build-root}/.dracut-tmp"
    mkdir -p "${DRACUT_TMP}"
    DRACUT_EXTRA=""
    if [ -d "%{indep-libdir}/dracut/modules.d/98ostree" ] || [ -d "%{libdir}/dracut/modules.d/98ostree" ]; then
      DRACUT_EXTRA="--add ostree"
    fi
    TMPDIR="${DRACUT_TMP}" dracut --verbose --no-hostonly --no-hostonly-cmdline --force \
      --tmpdir "${DRACUT_TMP}" \
      --conf "%{install-root}%{indep-libdir}/dracut/dracut.conf.d/10-velociraptor-bootc.conf" \
      --kmoddir "%{install-root}%{indep-libdir}/modules/${KVER}" \
      --kver "${KVER}" ${DRACUT_EXTRA} \
      "%{install-root}%{indep-libdir}/modules/${KVER}/initramfs.img"
  - |
    KVER=$(make -s kernelrelease)
    EFI_ARCH="x64"
    EFI_STUB="%{indep-libdir}/systemd/boot/efi/linux${EFI_ARCH}.efi.stub"
    [ -f "${EFI_STUB}" ] || EFI_STUB="%{libdir}/systemd/boot/efi/linux${EFI_ARCH}.efi.stub"
    [ -f "${EFI_STUB}" ] || { echo "error: EFI stub not found: ${EFI_STUB}" >&2; exit 1; }
    DRACUT_TMP="%{build-root}/.dracut-tmp"
    mkdir -p "${DRACUT_TMP}"
    cat <<'EOF' > "${DRACUT_TMP}/os-release"
    NAME="velociraptor"
    PRETTY_NAME="velociraptor Gaming (Freedesktop + Noctalia)"
    ID=velociraptor
    ID_LIKE=freedesktop-sdk
    VERSION="1.0 (Rolling)"
    VERSION_ID=1.0
    VARIANT="Umbriel Gaming"
    VARIANT_ID=gaming
    DEFAULT_HOSTNAME=velociraptor
    HOME_URL="https://github.com/GamingWithPenguins/velociraptor"
    SUPPORT_URL="https://github.com/GamingWithPenguins/velociraptor/issues"
    BUG_REPORT_URL="https://github.com/GamingWithPenguins/velociraptor/issues"
    IMAGE_ID=velociraptor
    OSTREE_VERSION=1.0
    EOF
    TMPDIR="${DRACUT_TMP}" ukify build \
      --linux="%{install-root}%{indep-libdir}/modules/${KVER}/vmlinuz" \
      --initrd="%{install-root}%{indep-libdir}/modules/${KVER}/initramfs.img" \
      --stub="${EFI_STUB}" \
      --os-release=@"${DRACUT_TMP}/os-release" \
      --uname="${KVER}" \
      --cmdline="rw quiet splash systemd.show_status=auto" \
      --output="%{install-root}%{indep-libdir}/modules/${KVER}/uki.efi"
    rm -rf "${DRACUT_TMP}"
