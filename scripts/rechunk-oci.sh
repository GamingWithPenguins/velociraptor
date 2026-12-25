#!/usr/bin/env bash
set -euo pipefail

IN_OCI="${1:-./out/oci}"
OUT_OCI="${2:-./out/oci-rechunked}"
TARGET_LAYERS="${TARGET_LAYERS:-120}"
CHUNKAH_IMAGE="${CHUNKAH_IMAGE:-quay.io/coreos/chunkah:latest}"
RAW_TAG="localhost/velociraptor-raw:latest"
LINT_TAG="localhost/velociraptor-lint:latest"

if [[ ! -f "${IN_OCI}/oci-layout" ]]; then
  echo "error: ${IN_OCI} is not a checked-out OCI directory (missing oci-layout)" >&2
  exit 1
fi

if ! command -v podman >/dev/null 2>&1 || ! command -v skopeo >/dev/null 2>&1; then
  echo "error: podman and skopeo are required to run chunkah rechunking" >&2
  exit 1
fi

SUDO=""
if [[ "$(id -u)" -ne 0 ]] && command -v sudo >/dev/null 2>&1; then
  SUDO="sudo"
fi

ABS_OUT_OCI="$(realpath -m "${OUT_OCI}")"
OUT_PARENT="$(dirname "${ABS_OUT_OCI}")"
OUT_NAME="$(basename "${ABS_OUT_OCI}")"
TMP_CFG="$(mktemp /tmp/velociraptor-chunkah-cfg.XXXXXX.json)"

cleanup_rechunk() {
  rm -f "${TMP_CFG}" >/dev/null 2>&1 || true
  ${SUDO} podman rmi -f "${RAW_TAG}" "${LINT_TAG}" >/dev/null 2>&1 || true
}
trap cleanup_rechunk EXIT

mkdir -p "${OUT_PARENT}"
rm -rf "${ABS_OUT_OCI}"

echo "==> Loading ${IN_OCI} into containers-storage for chunkah rechunking"
${SUDO} skopeo copy "oci:${IN_OCI}" "containers-storage:${RAW_TAG}"
${SUDO} podman inspect "${RAW_TAG}" > "${TMP_CFG}"

echo "==> Rechunking into up to ${TARGET_LAYERS} compressed OCI layers via ${CHUNKAH_IMAGE}"
${SUDO} podman run --rm \
  --mount=type=image,src="${RAW_TAG}",target=/chunkah \
  -v "${TMP_CFG}:/run/chunkah-config.json:ro" \
  -v "${OUT_PARENT}:/run/out" \
  "${CHUNKAH_IMAGE}" build \
  --verbose \
  --compressed \
  --max-layers "${TARGET_LAYERS}" \
  --config /run/chunkah-config.json \
  --output "oci:/run/out/${OUT_NAME}"

${SUDO} chown -R "$(id -u):$(id -g)" "${ABS_OUT_OCI}"
${SUDO} podman rmi -f "${RAW_TAG}" >/dev/null 2>&1 || true

echo "==> Running bootc container lint validation on rechunked OCI image"
${SUDO} skopeo copy "oci:${ABS_OUT_OCI}" "containers-storage:${LINT_TAG}"
BOOTC_LABEL=$( ${SUDO} podman inspect --format '{{index .Config.Labels "containers.bootc"}}' "${LINT_TAG}" 2>/dev/null || true )
if [[ "${BOOTC_LABEL}" != "1" ]]; then
  echo "error: rechunked image lost containers.bootc=1 label (got: '${BOOTC_LABEL}')" >&2
  exit 1
fi
${SUDO} podman run --rm --entrypoint /usr/bin/bootc "${LINT_TAG}" container lint
