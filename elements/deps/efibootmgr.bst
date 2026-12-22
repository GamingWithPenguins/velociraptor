kind: make

description: |
  UEFI Boot Manager CLI utility (efibootmgr) built against freedesktop-sdk efivar and popt.

sources:
- kind: git_repo
  url: github:rhboot/efibootmgr.git
  track: master
  ref: 18-0-gc3f9f0534e32158f62c43564036878b93b9e0fd6

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-make.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pkg-config.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/efivar.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/popt.bst
- core/base-platform.bst

runtime-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/efivar.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/popt.bst
- core/base-platform.bst

variables:
  make-args: >-
    EFIDIR="velociraptor"
    EFI_LOADER=systemd-bootx64.efi
    prefix="%{prefix}"
    sbindir="%{sbindir}"
    libdir="%{libdir}"
    mandir="%{mandir}"
    CPPFLAGS="-Wno-error"
