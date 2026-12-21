kind: junction

sources:
- kind: git_repo
  url: gitlab:freedesktop-sdk/freedesktop-sdk.git
  track: freedesktop-sdk-25.08
  ref: freedesktop-sdk-25.08.21-0-g4f9db96163eb41a97e473953af05cfb4132be9fa

config:
  options:
    target_arch: x86_64
    bootstrap_build_arch: x86_64
