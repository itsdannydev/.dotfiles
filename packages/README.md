# Packages

What to install on a fresh system, besides the dotfiles themselves.

| File | What it holds |
| --- | --- |
| [`dotfiles-requirements.txt`](dotfiles-requirements.txt) | Packages the dotfiles need, from the official repos and the AUR |
| [`apps.txt`](apps.txt) | Apps I want on every system, from the official repos |
| [`aur.txt`](aur.txt) | Every AUR package I have installed |
| [`manual.md`](manual.md) | Apps installed by hand, without a package manager |

Only want the dotfiles? `dotfiles-requirements.txt` is all you need.

> [!NOTE]
> The package names and commands here are for Arch, using `pacman` and `yay`. On other distros, install the equivalent packages with your own package manager. Names may differ.

Run the commands below from this folder.

## Dotfiles requirements

Something in the dotfiles breaks if one of these is missing.

Official repos, everything above the AUR heading:

```bash
grep -B999 '# ---- AUR' dotfiles-requirements.txt | grep -oE '^[^# ]+' | sudo pacman -S --needed -
```

AUR, everything below it (needs `yay`, see `manual.md`):

```bash
grep -A999 '# ---- AUR' dotfiles-requirements.txt | grep -oE '^[^# ]+' | yay -S --needed -
```

The last `grep` picks out just the package names, without the comments.

## Apps

The dotfiles work without these.

```bash
grep -oE '^[^# ]+' apps.txt | sudo pacman -S --needed -
```

Both lists are edited by hand. If a package fits both, it goes in `dotfiles-requirements.txt`.

## Manual installs

`manual.md` has one entry per app: the link, what it needs, where it ends up, and how to install and uninstall it.

To add an app, copy the blank template at the bottom of the file.

## AUR packages

Install `yay` first (see `manual.md`), then install everything in the list:

```bash
yay -S --needed - < aur.txt
```

Update the list after adding or removing an AUR package:

```bash
pacman -Qqem | grep -v -- '-debug$' > aur.txt
```

`grep` leaves out the `-debug` packages, which aren't needed.
