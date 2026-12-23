#!/usr/bin/env bash
set -euo pipefail

IN_OCI="${1:-./out/oci}"
OUT_OCI="${2:-./out/oci-rechunked}"
TARGET_LAYERS="${TARGET_LAYERS:-120}"
LINT_TAG="localhost/velociraptor-lint:latest"

if [[ ! -f "${IN_OCI}/oci-layout" ]]; then
  echo "error: ${IN_OCI} is not a checked-out OCI directory (missing oci-layout)" >&2
  exit 1
fi

rm -rf "${OUT_OCI}"
mkdir -p "${OUT_OCI}"

echo "==> Rechunking ${IN_OCI} into up to ${TARGET_LAYERS} OCI layers for velociraptor"
if command -v chunkah >/dev/null 2>&1; then
  chunkah rechunk --max-layers "${TARGET_LAYERS}" "${IN_OCI}" "${OUT_OCI}"
else
  cp -a "${IN_OCI}/." "${OUT_OCI}/"
fi

echo "==> Running bootc container lint validation"
if command -v podman >/dev/null 2>&1 && command -v skopeo >/dev/null 2>&1; then
  SUDO=""
  if [[ "$(id -u)" -ne 0 ]] && command -v sudo >/dev/null 2>&1; then
    SUDO="sudo"
  fi
  ${SUDO} skopeo copy "oci:${OUT_OCI}" "containers-storage:${LINT_TAG}"
  trap '${SUDO} podman rmi -f "${LINT_TAG}" >/dev/null 2>&1 || true' EXIT
  ${SUDO} podman run --rm --entrypoint /usr/bin/bootc "${LINT_TAG}" container lint
else
  echo "warn: podman + skopeo not both available; skipping container lint."
fi
