kind: meson

description: |
  xdg-desktop-portal-gtk backend for FileChooser, Settings, and AppChooser dialogs.

sources:
- kind: git_repo
  url: github:flatpak/xdg-desktop-portal-gtk.git
  track: "1.15.*"
  ref: 1.15.3-0-g337202d4e7179857bc37b03c1a6d8c9d92e47c44

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/gtk3.bst

runtime-depends:
- core/base-platform.bst
- desktop/adw-gtk3.bst
