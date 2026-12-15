---
icon: lucide/rocket
---

# Linux Dotfiles

## Install

```bash
# Dev container
curl -fsSL https://dotfiles.hyperoot.dev/setup.sh | bash

# WSL
curl -fsSL https://dotfiles.hyperoot.dev/setup.sh | bash -s -- wsl

# Workstation
curl -fsSL https://dotfiles.hyperoot.dev/setup.sh | bash -s -- workstation
```

Setup uses the published repository, runs without prompts, and may require root or passwordless sudo. It creates `~/Projects/dotfiles` if a checkout is absent.

For VS Code Dev Containers, set the dotfiles repository to `https://github.com/HYP3R00T/dotfiles` and the install command to `setup.sh`. The default profile is `devcontainer`.

See [Sync dotfiles](sync.md) to save local changes to GitHub, apply changes on another machine, or add a configuration.
