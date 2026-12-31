# Packages

What to install on a fresh system, besides the dotfiles themselves.

| File | What it holds |
| --- | --- |
| [`manual.md`](manual.md) | Apps installed by hand, without a package manager |
| [`aur.txt`](aur.txt) | Packages installed from the AUR |

## Manual installs

`manual.md` has one entry per app: the link, what it needs, where it ends up, and how to install and uninstall it.

To add an app, copy the blank template at the bottom of the file.

## AUR packages

Install `yay` first (see `manual.md`), then run these from this folder.

Install everything in the list:

```bash
yay -S --needed - < aur.txt
```

Update the list after adding or removing an AUR package:

```bash
pacman -Qqem | grep -v -- '-debug$' > aur.txt
```

`grep` leaves out the `-debug` packages, which get built alongside some AUR packages and aren't needed.
