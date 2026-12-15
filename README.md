# Dotfiles

Dotfiles and setup for dev containers, WSL, and Linux workstations.

## Install

```bash
# Dev container
curl -fsSL https://dotfiles.hyperoot.dev/setup.sh | bash

# WSL
curl -fsSL https://dotfiles.hyperoot.dev/setup.sh | bash -s -- wsl

# Workstation
curl -fsSL https://dotfiles.hyperoot.dev/setup.sh | bash -s -- workstation
```

Setup runs without prompts and may require root or passwordless sudo. The hosted installer uses the published version of this repository.

For VS Code Dev Containers, configure this repository as your dotfiles repository and `setup.sh` as the install command. The default profile is `devcontainer`.

## Local checkout

```bash
git clone https://github.com/HYP3R00T/dotfiles.git ~/Projects/dotfiles
cd ~/Projects/dotfiles
./setup.sh                # Dev container (default)
./setup.sh wsl            # WSL
./setup.sh workstation    # Linux workstation
```

Use `--dotfiles-only --dry-run` after the profile to preview dotfile changes.

See the [documentation](https://dotfiles.hyperoot.dev) for setup details and managing changes.
