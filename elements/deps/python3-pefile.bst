kind: pyproject

description: |
  Python pefile PE/COFF parser required by ukify to generate Unified Kernel Images (uki.efi).

sources:
- kind: pypi
  url: "pypi:"
  name: pefile
  ref:
    sha256sum: 3ff6c5d8b43e8c37bb6e6dd5085658d658a7a0bdcd20b6a07b1fcfc1c4e9d632
    suffix: 03/4f/2750f7f6f025a1507cd3b7218691671eecfd0bbebebe8b39aa0fe1d360b8/pefile-2024.8.26.tar.gz

build-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/python3.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/python3-setuptools.bst
- junction: junctions/freedesktop-sdk.bst
  filename: components/python3-wheel.bst

runtime-depends:
- junction: junctions/freedesktop-sdk.bst
  filename: components/python3.bst
