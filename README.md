# dotfiles

Personal configuration files for Ubuntu and Ubuntu-based systems.

## Contents

| Path in repo | Symlinked to             |
|--------------|--------------------------|
| `nvim/`      | `~/.config/nvim`         |

## Installation

Clone the repo and run the install script:

```bash
git clone <repo-url> ~/git/dotfiles
cd ~/git/dotfiles
./install.sh
```

The script creates symlinks from the repo into the appropriate locations in `$HOME`. Any pre-existing files or directories are backed up to `~/.dotfiles_backup/<timestamp>/` before being replaced.

## Adding new configs

1. Copy the config directory/file into the repo.
2. Add an entry to the `LINKS` map in `install.sh`.
3. Commit and push.

## Requirements

- Neovim (`sudo apt install neovim`)
