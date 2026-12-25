kind: stack

description: |
  Pure freedesktop-sdk core system stack (systemd, Plymouth, cryptsetup, lvm2, btrfs-progs, dosfstools, CUPS, curl, sudo, openssh, PipeWire, Flatpak) + local system-plumbing.

depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/runtime-minimal.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/systemd.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cryptsetup.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/lvm2.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/btrfs-progs.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/dosfstools.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cups.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/cups-daemon.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/curl.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/sudo.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/openssh.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/dbus.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/polkit.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/flatpak.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/pipewire.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/wireplumber.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/flatpak-xdg-utils.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/bluez.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/ca-certificates.bst
- deps/system-plumbing.bst
- core/plymouth.bst
