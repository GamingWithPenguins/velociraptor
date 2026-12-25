<p align="center">
  <img src="assets/velociraptor.webp" alt="velociraptor logo" width="260" />
</p>

# velociraptor

Pure `freedesktop-sdk` (25.08) BuildStream v2 desktop gaming OS inspired by Bluefin Dakota with two deliberate breaks (which makes it way too mesy to fork Dakota):

1. **Pure Freedesktop + Noctalia Stack**: Replaces all GNOME OS / `gnome-build-meta` components with clean `freedesktop-sdk`, `greetd` + Noctalia Greeter, Umbriel + Noctalia Shell v5, Luciole, WezTerm, imv, Zen Browser, native Steam, Homebrew CLI tools (`git`, `fish`, `neovim`, `lazygit`), CUPS printing. Desktop apps are provided by Flatpak. 
2. **One Unified Gaming Image Only**: A single open-source Mesa/Vulkan gaming image combining the Open Gaming Collective (OGC) kernel, Steam compat, `steam-devices`, Feral GameMode, etc. My gaming setups are all AMD so no Nvidia stuff either (as I cant test it).
3. **Default applications are themable**: Because Noctalia's theming is what propells it's user interface from being a good looking shell to the best looking one. While applications will never look the same amongst different toolkits, the more consistancy the better. Desktop applications Noctalia can theme directly take precendent (i.e. Zen Browser over vanilla Firefox).
4. **Future changes**: Futher deviations from Dakota are planned in the future i.e. 
  - Changing the bootloader from systemd-boot to rEFInd as it offers a better user interface for dual booting as well as dynamically creating entries for bootlable USB devices.
  - Adding a Niri variant, based around the niri-spicy out of branch fixes which includes support for HDR, a Vulkan renderer, tearing control and direct scanout for fullscreen.
