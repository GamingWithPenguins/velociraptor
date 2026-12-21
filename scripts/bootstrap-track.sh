#!/usr/bin/env bash
set -euo pipefail

ARCH="x86_64"

echo "==> Step 1: Tracking freedesktop-sdk BuildStream junctions (plugin junctions use pinned PyPI tarballs)"
bst -o target_arch "${ARCH}" source track \
  junctions/freedesktop-sdk.bst \
  junctions/freedesktop-sdk-i686.bst

echo "==> Step 2: Tracking cargo2 Cargo.lock crate manifests (and refreshing upstream refs) across velociraptor"
bst -o target_arch "${ARCH}" source track \
  core/bootloader.bst \
  core/bootc.bst \
  core/ujust.bst \
  login/greetd.bst \
  desktop/xwayland-satellite.bst \
  apps/wezterm.bst

echo "==> Step 3: Optionally refresh all remaining trackable git_repo / pypi sources"
bst -o target_arch "${ARCH}" source track --deps all oci/bootc-image.bst

echo "==> All element refs and Cargo.lock crate checksums are now pinned for GitHub publication."
