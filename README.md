# Dotfiles

Mise installs tools and applies dotfiles for Linux workstations, WSL, and Dev Containers. The `config/` directory mirrors your home directory. The three setup profiles under `mise/` use that same source tree and each define their own packages and tools. Setup deploys the Hyprland and Omarchy settings on an Omarchy workstation.

## Setup

Keep one checkout so the history, deployment sources, and future edits are easy to find. Mise 2026.11.12 or newer is required.

```bash
git clone https://github.com/HYP3R00T/dotfiles.git ~/Projects/dotfiles
cd ~/Projects/dotfiles
bash setup.sh workstation --dotfiles-only --dry-run
```

Use `workstation`, `wsl`, or `devcontainer`. The default is `devcontainer`. Remove `--dry-run` to deploy the dotfiles. Run `bash setup.sh <profile>` for full bootstrap, which also installs native packages and tools, sets the profile's login shell, and configures Git identity.

Setup runs without prompts. System packages and login-shell changes require root or passwordless privilege elevation; if access, downloads, or existing configuration prevent setup, it fails and reports the problem instead of asking for input. Review existing files before applying dotfiles.

For VS Code Dev Containers, set the dotfiles repository to `https://github.com/HYP3R00T/dotfiles` and the install command to `setup.sh`. With no profile argument, setup selects `devcontainer`.

The hosted installer creates or uses the same checkout. An existing checkout can be updated with Git before rerunning setup.

```bash
curl -fsSL https://dotfiles.hyperoot.dev/setup.sh | bash -s -- wsl
```

### Dynamic Workspaces on Omarchy

Workstation setup installs [HyperShell Dynamic Workspaces](https://github.com/HYP3R00T/hypershell/tree/main/plugins/dynamic-workspaces) before deploying the Hyprland bindings. It uses `~/Projects/hypershell`, cloning the repository if needed; update an existing checkout yourself. The installer preserves locally modified plugin files and stops if they need reconciliation. Run setup again to update the installed plugin. The dry run only reports the installation step.

The optional AltSwitch binding is loaded when its separate plugin is installed.

On an Omarchy workstation, setup keeps the built-in dock visible at the bottom. Manage pinned applications with `omarchy dock pin <desktop-id>` and `omarchy dock unpin <desktop-id>`; setup preserves the existing pins.

### Herdr Desktop on Omarchy

The workstation profile restores the Carbon layout with the Linear Carbon dark theme, docked Files and Changes panels, keyboard settings, and Hyprland shortcut and border rule. Install Herdr Desktop separately, then select **Carbon** under **Settings → Look** on first launch. Herdr remembers the selection locally.

The panels are adapted from [Herdr Desktop v0.1.18](https://github.com/herdrdev/herdr-app/tree/v0.1.18). See the [Herdr license](./config/.config/herdr-app/LICENSE-Herdr.txt) and [Lucide icon notices](./config/.config/herdr-app/LICENSE-Lucide.txt).

## Keep dotfiles in sync

Setup installs `~/.config/mise/conf.d/dotfiles.toml` from the tracked `config/.config/mise/conf.d/dotfiles.toml.tera` template. It points to the checkout used for setup, so the native capture command works outside the repo. For profile-specific deployment previews, run the helper from the checkout and pass `wsl` or `devcontainer` as its first argument when needed.

- **Repo to machine.** Run `git pull --ff-only`, then use `./scripts/dotfiles.sh diff` to preview the profile. Files explicitly listed in the profile, such as the Zed settings and keymap, support `diff <path>` and `apply <path>`.
- **Machine to repo.** Run `mise dot add --no-apply <path>` to copy a live file into the checkout. Add `--dry-run` to preview the destination. Review the diff, then stage, commit, and push the selected files.
- **Edit in the repo.** Change the matching file under `config/`, then preview the deployment with `./scripts/dotfiles.sh diff`.

The part of a path after `config/` is its path under `~/`. For example, `config/.zshrc` deploys to `~/.zshrc`, and `config/.config/zsh/aliases.zsh` deploys to `~/.config/zsh/aliases.zsh`. To include a new Omarchy-only file, add a workstation profile entry for it.

Mise copies files into place so applications can rewrite their live settings. If a live file already has different content, compare and merge the two versions before replacing it. Keep machine-specific settings, such as monitor geometry, and secrets out of the public repository.

## Repository layout

| Path | Purpose |
| --- | --- |
| `config/` | Home-directory layout of saved preferences, including `.zshrc` and `.config/zed/` |
| `mise.toml` | Development tools and tasks for this repository |
| `mise/{workstation,wsl,devcontainer}.mise.toml` | Per-profile packages, tools, and dotfile deployment |
| `setup.sh` | Bootstrap or dotfiles-only setup |

[MIT license](./LICENSE)
