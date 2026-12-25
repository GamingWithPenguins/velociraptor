#!/usr/bin/env bash
set -euo pipefail

ARCH="x86_64"
REGISTRY="ghcr.io/gamingwithpenguins/velociraptor"
TAG="${1:-latest}"
OUT_DIR="./out/oci"

cleanup_buildbox() {
  for sig in TERM KILL; do
    for p in /proc/[0-9]*/comm; do
      [ -r "${p}" ] || continue
      read -r name < "${p}" || continue
      case "${name}" in
        buildbox-casd|buildbox-fuse|bwrap)
          pid="${p#/proc/}"
          kill -"${sig}" "${pid%/comm}" 2>/dev/null || true
          ;;
      esac
    done
    [ "${sig}" = "TERM" ] && sleep 2 || true
  done
}
trap cleanup_buildbox EXIT

echo "==> Building velociraptor (${ARCH}) via BuildStream 2"
bst -o target_arch "${ARCH}" build oci/bootc-image.bst

rm -rf "${OUT_DIR}"
mkdir -p "${OUT_DIR}"
bst -o target_arch "${ARCH}" artifact checkout --directory "${OUT_DIR}" oci/bootc-image.bst

echo "==> Checked out OCI image layout at: ${OUT_DIR}"

if command -v skopeo >/dev/null 2>&1 && [[ "${PUSH:-0}" == "1" ]]; then
  echo "==> Pushing oci:${OUT_DIR} to docker://${REGISTRY}:${TAG}"
  skopeo copy "oci:${OUT_DIR}" "docker://${REGISTRY}:${TAG}"
fi
