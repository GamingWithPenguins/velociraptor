kind: manual

description: |
  Valve official steam-devices controller and VR hardware udev rules.

sources:
- kind: git_repo
  url: github:ValveSoftware/steam-devices.git
  track: master
  ref: 20240522-0-g71a9c2e8d104

build-depends:
- core/base-platform.bst

runtime-depends:
- core/base-platform.bst

config:
  install-commands:
  - |
    install -Dm644 60-steam-input.rules "%{install-root}%{indep-libdir}/udev/rules.d/60-steam-input.rules"
    install -Dm644 60-steam-vr.rules "%{install-root}%{indep-libdir}/udev/rules.d/60-steam-vr.rules"
