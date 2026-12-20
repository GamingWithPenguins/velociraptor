kind: stack

description: |
  Toolkit-agnostic companion libraries stack (gvfs, poppler, libarchive, inih, sassc) for Luciole, imv, and adw-gtk3 (zero GTK3).

depends:
- deps/gvfs.bst
- deps/inih.bst
- deps/sassc.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/poppler.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/libarchive.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/librsvg.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/json-glib.bst
- core/base-platform.bst
