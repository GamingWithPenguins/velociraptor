kind: meson

description: |
  adw-gtk3 & adw-gtk3-dark GTK3 port of libadwaita, retained as Noctalia's dynamic GTK target.

sources:
- kind: git_repo
  url: github:lassekongo83/adw-gtk3.git
  track: "v*"
  ref: v6.5-0-g34a69db97369475e931b10ce699d0be2307a5def

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: public-stacks/buildsystem-meson.bst
- deps/desktop-libs.bst

runtime-depends:
- deps/desktop-libs.bst
