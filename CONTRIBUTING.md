# Contributing to velociraptor

1. Keep the project's two deliberate design breaks from Bluefin Dakota clear: pure `freedesktop-sdk` + Noctalia (no GNOME OS components) and a **single unified AMD/Mesa gaming image** (no non-gaming or NVIDIA variants).
2. Run `just validate` before editing or opening a pull request to verify the BuildStream 2 closure.
3. Keep upstream source patches structured under `patches/linux/` or `patches/common/`, shared OS overlay files under `files/overlay/`, and feature-owned assets in dedicated `files/<feature>/` folders.
4. Test bootability locally with `just build`, `just rechunk`, and `just boot-test` (or `just show-me-the-future` for full UEFI QEMU verification).
