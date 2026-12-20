kind: stack

description: |
  Dakota 32-bit (i686) compatibility stack aggregator + split GameMode and Valve steam-devices udev rules.

depends:
- core/base-platform.bst
- deps/gamemode.bst
- deps/steam-devices.bst
- junction: junctions/freedesktop-sdk-i686.bst
  filename: public-stacks/runtime-minimal.bst
- junction: junctions/freedesktop-sdk-i686.bst
  filename: components/mesa-headers.bst
- junction: junctions/freedesktop-sdk-i686.bst
  filename: components/libdrm.bst
- junction: junctions/freedesktop-sdk-i686.bst
  filename: components/alsa-lib.bst
- junction: junctions/freedesktop-sdk-i686.bst
  filename: components/pipewire.bst
- junction: junctions/freedesktop-sdk-i686.bst
  filename: components/xorg-lib-x11.bst
- junction: junctions/freedesktop-sdk-i686.bst
  filename: components/xorg-lib-xcb.bst
