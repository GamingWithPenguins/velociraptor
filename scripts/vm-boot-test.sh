#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-boot-test}"
OCI_DIR="./out/oci-rechunked"
[[ -d "${OCI_DIR}" ]] || OCI_DIR="./out/oci"
DISK_IMG="./out/disk/velociraptor.raw"
LOCAL_REF="localhost/velociraptor-vm:test"

echo "==> Running velociraptor VM mode: ${MODE}"
case "${MODE}" in
  boot-fast)
    exec bcvk ephemeral run-ssh --virtiofs "oci:${OCI_DIR}"
    ;;
  boot-test)
    bcvk ephemeral run --timeout 180 "oci:${OCI_DIR}" -- \
      "systemctl is-system-running --wait && bootc status"
    ;;
  disk)
    SUDO=""
    if [[ "$(id -u)" -ne 0 ]] && command -v sudo >/dev/null 2>&1; then
      SUDO="sudo"
    fi
    mkdir -p ./out/disk
    truncate -s 20G "${DISK_IMG}"
    ${SUDO} skopeo copy "oci:${OCI_DIR}" "containers-storage:${LOCAL_REF}"
    ${SUDO} podman run --rm --privileged --pid=host \
      -v /dev:/dev \
      -v "$(pwd)/out/disk:/output" \
      --security-opt label=type:unconfined_t \
      --entrypoint /usr/bin/bootc \
      "${LOCAL_REF}" install to-disk --via-loopback --filesystem btrfs "/output/velociraptor.raw"
    exec qemu-system-x86_64 -enable-kvm -m 4096 -smp 4 \
      -drive if=pflash,format=raw,readonly=on,file=/usr/share/edk2/ovmf/OVMF_CODE.fd \
      -drive format=raw,file="${DISK_IMG}"
    ;;
  *)
    echo "Usage: $0 [boot-fast|boot-test|disk]" >&2
    exit 1
    ;;
esac
