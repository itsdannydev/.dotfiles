# Manual installs

Apps installed manually without package managers.
Clone every repo into `~/.local/src/`, not into the dotfiles. The app's own install script decides where the rest goes.

## yay (ONLY FOR ARCH)
Installs apps from the AUR.

- Link: https://github.com/Jguer/yay
- Needs: `sudo pacman -S --needed git base-devel`
- Source: `~/.local/src/yay`
- App: `/usr/bin/yay`
- Uninstall: `sudo pacman -Rns yay`
- Source Deletable: Yes. `rm -rf ~/.local/src/yay`
- Notes:
  - Install this before any other AUR app
  - Only the first install is manual, after that `yay` updates itself along with everything else
- Installation:
```bash
git clone https://aur.archlinux.org/yay.git ~/.local/src/yay
cd ~/.local/src/yay
makepkg -si
```

## victus-hub
Fan, power and keyboard control. Only for HP Victus and Omen laptops (mine is board 8BD5).

- Link: https://github.com/evident0/victus-hub
- Needs: Run `./scripts/install --check` to see missing packages
- Source: `~/.local/src/victus-hub`
- App: `/opt/victus-hub-app`
- Uninstall: `./scripts/uninstall`
- Source Deletable: Yes. `rm -rf ~/.local/src/victus-hub` 
- Notes:
  - Update the system and reboot before installing. The kernel headers must match the running kernel
  - Replaces the hp-wmi kernel driver, so run `dkms status` if fan control breaks after a kernel update
  - To uninstall after deleting the source, clone the repo again, or use `/opt/victus-hub` if it exists (`./install.sh` and the app's Update button create it)
- Installation:
```bash
git clone https://github.com/evident0/victus-hub ~/.local/src/victus-hub
cd ~/.local/src/victus-hub
./scripts/install --check # lists missing packages, install those first
./scripts/install
```

## claude-code
Anthropic's coding assistant for the terminal.

- Link: https://github.com/anthropics/claude-code
- Needs: nothing
- Source: none, the installer downloads a ready-built program
- App: `~/.local/share/claude` (`~/.local/bin/claude` is a link to it)
- Uninstall: `rm -rf ~/.local/bin/claude ~/.local/share/claude`
- Source Deletable: N/A 
- Notes:
  - Updates itself
  - Settings, memory and chat history are in `~/.claude` and `~/.claude.json`. Uninstalling leaves them there
- Installation:
```bash
curl -fsSL https://claude.ai/install.sh | bash
```



<!-- Copy this for a new app

## app-name
What it does, and why I want it.

- Link:
- Needs:
- Source: `~/.local/src/app-name`
- App:
- Uninstall:
- Source Deletable: Yes/No, `rm -rf ~/.local/src/app-name`
- Notes:
- Installation:

-->
