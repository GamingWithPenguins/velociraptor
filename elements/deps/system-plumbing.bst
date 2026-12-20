kind: stack

description: |
  System plumbing aggregator (NetworkManager, ostree, skopeo) backed directly by verified freedesktop-sdk components.

depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/networkmanager.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/ostree.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/skopeo.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/glib.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/fuse3.bst
