# UTU_OhMyBash

A small, Ubuntu-focused helper for installing Oh My Bash and a set of recommended CLI tools and aliases.

This repository contains a simple interactive installer script (`install.sh`) that helps set up `oh-my-bash`, useful terminal tools, convenient Git aliases, and themes for a better Bash experience on Ubuntu servers.

## Requirements

- Ubuntu (or Debian-based) system
- `sudo` privileges
- `curl` and `git` (the script will attempt to install them if missing)

## Installation

Clone or copy this repository to your server, then run the installer:

```bash
bash install.sh
```

Or make it executable and run:

```bash
chmod +x install.sh
./install.sh
```

## What the script does

When you run `install.sh` you'll see a menu with the following options:

1. Install Oh My Bash only — installs core dependencies and the official Oh My Bash installer.
2. Install Oh My Bash + tools — installs terminal utilities such as `eza`, `bat`, `fzf`, `btop`, and `tig`.
3. Install full setup + aliases — installs everything above, appends useful aliases to your `~/.bashrc`, and prompts to change the theme.
4. Change theme — interactively switch `OSH_THEME` in your `~/.bashrc` (choices: `powerline`, `agnoster`, `minimal`).
5. Exit

After the script finishes, reload your shell configuration:

```bash
source ~/.bashrc
```

Then try some commands added or shortened by the script, for example:

```bash
gl   # git log --oneline --graph --decorate --all
gs   # git status
tig  # text-mode git UI (if installed)
```

## Notes

- The script targets Ubuntu / Debian-based distributions and uses `apt` for package installation.
- It appends aliases to your existing `~/.bashrc`; review the changes if you have custom configurations.
- The Oh My Bash installer is fetched from the upstream project URL.

## Contributing

Bug reports, improvements, or new alias suggestions are welcome. Open an issue or submit a pull request.

## License

This project is provided as-is. Add a license file if you want to clarify reuse terms.
