# Manual installs

Apps directly installed from source.
Clone every repo into `~/.local/src/`, not into the dotfiles. The app's own install script decides where the rest goes.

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
  
```bash
git clone https://github.com/evident0/victus-hub ~/.local/src/victus-hub
cd ~/.local/src/victus-hub
./scripts/install --check # lists missing packages, install those first
./scripts/install
```

<!-- Copy this for a new app

## app-name
What it does, and why I want it.

- Link:
- Needs:
- Source: `~/.local/src/app-name`
- App:
- Uninstall:
- Source deletable: Yes/No, `rm -rf ~/.local/src/app-name`
- Notes:

-->
