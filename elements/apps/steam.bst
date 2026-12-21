kind: manual

description: |
  Valve Steam native launcher packaged using Project Bluefin Dakota's i686 compat + steam-devices pattern.

sources:
- kind: tar
  url: steam:steam_1.0.0.87.tar.gz
  ref: 649375d2f9377f8009aaf3e2ff09978041eb9114897d9c5a3886f1d82e27ba1f

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-make.bst
- core/base-platform.bst
- deps/steam-compat-i686.bst

runtime-depends:
- core/base-platform.bst
- core/kernel.bst
- deps/steam-compat-i686.bst
- desktop/xwayland-satellite.bst
- desktop/portals-stack.bst
- desktop/papirus-icon-theme.bst

config:
  install-commands:
  - |
    make install DESTDIR="%{install-root}" PREFIX="%{prefix}"
    ln -sf ../lib/steam/bin_steam.sh "%{install-root}%{bindir}/steam"
