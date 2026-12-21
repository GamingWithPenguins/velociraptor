kind: script

description: |
  Packages system/os-compose.bst into the single unified velociraptor gaming bootc OCI image (no non-gaming, no NVIDIA) via freedesktop-sdk build-oci.

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: oci/oci-builder.bst
- filename: system/os-compose.bst
  config:
    location: /layer

config:
  commands:
  - |
    cd "%{install-root}"
    build-oci <<EOF
    gzip: gzip
    images:
    - os: linux
      architecture: "amd64"
      layer: /layer
      comment: "Build unified velociraptor gaming bootc OCI image"
      config:
        Entrypoint:
        - "/sbin/init"
        Labels:
          containers.bootc: "1"
          ostree.bootable: "1"
          org.opencontainers.image.title: "velociraptor"
          org.opencontainers.image.description: "Pure freedesktop-sdk + Noctalia single gaming bootc image (zero GNOME OS, zero NVIDIA)"
          org.opencontainers.image.base.name: "freedesktop-sdk-25.08"
          velociraptor.variant: "gaming-only"
          velociraptor.nvidia: "none"
    EOF
