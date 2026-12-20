kind: pyproject

description: |
  Python pefile PE/COFF parser required by ukify to generate Unified Kernel Images (uki.efi).

sources:
- kind: pypi
  name: pefile
  ref: 2024.8.26-0-gpefile20240826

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
