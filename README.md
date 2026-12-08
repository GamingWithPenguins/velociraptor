# velociraptor

Pure `freedesktop-sdk` (25.08) BuildStream v2 desktop gaming OS inspired by Bluefin Dakota with two deliberate breaks (which makes it way too mesy to fork Dakota):

1. **Pure Freedesktop + Noctalia Stack**: Replaces all GNOME OS / `gnome-build-meta` components with clean `freedesktop-sdk`, `greetd` + Noctalia Greeter, Umbriel + Noctalia Shell v5, Luciole, WezTerm, imv, Zen Browser, native Steam, Homebrew CLI tools (`git`, `fish`, `neovim`, `lazygit`), CUPS printing, and an 11-app Flathub suite (Paperwork, File Roller, Spotify, Heroic, Popsicle, Bitwarden, GIMP, mpv, Discord, Zed, Collabora Office).
2. **One Unified Gaming Image Only**: A single open-source Mesa/Vulkan gaming image combining the Open Gaming Collective (OGC) kernel, Steam compat, `steam-devices`, Feral GameMode, etc. My gaming setups are all AMD so no Nvidia stuff either (as I cant test it)
