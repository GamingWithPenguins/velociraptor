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
    rm -rf /layer/run/* /layer/run/.[!.]* /layer/run/..?* 2>/dev/null || true
    rm -rf /layer/tmp/* /layer/tmp/.[!.]* /layer/tmp/..?* 2>/dev/null || true
    mkdir -p -m 0755 /layer/dev /layer/proc /layer/sys /layer/run /layer/var /layer/sysroot /layer/boot /layer/etc /layer/usr/lib/composefs /layer/usr/lib/tmpfiles.d
    mkdir -p -m 1777 /layer/tmp

    [ -f /layer/usr/lib/composefs/setup-root-conf.toml ] || { echo "error: missing /usr/lib/composefs/setup-root-conf.toml" >&2; exit 1; }
    [ -f /layer/usr/lib/bootc/install/00-defaults.toml ] || { echo "error: missing /usr/lib/bootc/install/00-defaults.toml" >&2; exit 1; }
    [ -f /layer/usr/lib/dracut/modules.d/51bootc/module-setup.sh ] || { echo "error: missing 51bootc dracut module" >&2; exit 1; }
    [ ! -e /layer/usr/lib/ostree/prepare-root.conf ] || { echo "error: prepare-root.conf forces OSTree mode and breaks composefs+systemd-boot" >&2; exit 1; }

    if [ -d /layer/root ] && [ ! -L /layer/root ]; then
      rmdir /layer/root 2>/dev/null || true
    fi
    if [ ! -e /layer/root ]; then
      mkdir -p -m 0700 /layer/var/roothome
      ln -sfn var/roothome /layer/root
    fi
    if [ ! -f /layer/usr/lib/tmpfiles.d/00-velociraptor-bootc.conf ] && ! grep -q '/var/roothome' /layer/usr/lib/tmpfiles.d/*.conf 2>/dev/null; then
      printf 'd /var/roothome 0700 root root -\n' > /layer/usr/lib/tmpfiles.d/00-velociraptor-bootc.conf
    fi

    if [ -f /layer/var/lib/noctalia-greeter/greeter.toml ] && [ ! -f /layer/etc/noctalia-greeter/greeter.toml ]; then
      mkdir -p -m 0755 /layer/etc/noctalia-greeter
      mv /layer/var/lib/noctalia-greeter/greeter.toml /layer/etc/noctalia-greeter/greeter.toml
      rmdir /layer/var/lib/noctalia-greeter 2>/dev/null || true
      printf 'C /var/lib/noctalia-greeter/greeter.toml 0644 greeter greeter - /etc/noctalia-greeter/greeter.toml\n' >> /layer/usr/lib/tmpfiles.d/00-velociraptor-bootc.conf
    fi

    touch /layer/etc/passwd /layer/etc/group
    if [ -x /layer/usr/bin/systemd-sysusers ]; then
      LD_LIBRARY_PATH="/layer%{libdir}/systemd:/layer%{libdir}" /layer/usr/bin/systemd-sysusers --root=/layer || true
    fi
    rm -f /layer/etc/.pwd.lock
    grep -q '^root:' /layer/etc/passwd || printf 'root:x:0:0:Super User:/root:/bin/sh\n' >> /layer/etc/passwd
    grep -q '^nobody:' /layer/etc/passwd || printf 'nobody:x:65534:65534:Kernel Overflow User:/:/sbin/nologin\n' >> /layer/etc/passwd
    grep -q '^linuxbrew:' /layer/etc/passwd || printf 'linuxbrew:x:990:990:Linuxbrew package manager:/var/home/linuxbrew:/sbin/nologin\n' >> /layer/etc/passwd
    grep -q '^greeter:' /layer/etc/passwd || printf 'greeter:x:989:989:greetd Noctalia Greeter:/var/lib/noctalia-greeter:/sbin/nologin\n' >> /layer/etc/passwd
    grep -q '^root:' /layer/etc/group || printf 'root:x:0:\n' >> /layer/etc/group
    grep -q '^wheel:' /layer/etc/group || printf 'wheel:x:10:\n' >> /layer/etc/group
    grep -q '^nobody:' /layer/etc/group || printf 'nobody:x:65534:\n' >> /layer/etc/group
    grep -q '^linuxbrew:' /layer/etc/group || printf 'linuxbrew:x:990:\n' >> /layer/etc/group
    grep -q '^greeter:' /layer/etc/group || printf 'greeter:x:989:\n' >> /layer/etc/group
    if [ ! -f /layer/etc/shadow ]; then
      printf 'root:*:19000:0:99999:7:::\n' > /layer/etc/shadow
    fi
    if [ ! -f /layer/etc/gshadow ]; then
      printf 'root:*::\n' > /layer/etc/gshadow
    fi
    chmod 0644 /layer/etc/passwd /layer/etc/group
    chmod 0600 /layer/etc/shadow /layer/etc/gshadow
    find /layer -type f ! -perm -u+r -exec chmod u+r {} + || true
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
          org.opencontainers.image.title: "velociraptor"
          org.opencontainers.image.description: "Pure freedesktop-sdk + Noctalia single gaming bootc image (zero GNOME OS, zero NVIDIA)"
          org.opencontainers.image.base.name: "freedesktop-sdk-25.08"
          velociraptor.variant: "gaming-only"
          velociraptor.nvidia: "none"
    EOF
