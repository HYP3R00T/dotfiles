# Sync dotfiles

The checkout at `~/Projects/dotfiles` is the source for your configurations. Files under `config/` mirror paths in your home directory. Syncing has two directions: capture a live change and push it, or pull a change and apply it locally.

```mermaid
flowchart LR
    A["Live configuration"] -->|"mise dot add --no-apply"| B["Dotfiles checkout"]
    B -->|"git add, commit, push"| C["GitHub repository"]
    C -->|"git pull --ff-only"| B
    B -->|"dotfiles.sh diff, then apply"| A
```

The diagram shows the direction of each operation. A newly added configuration follows the same path after it is captured into the checkout.

## Local changes → GitHub

After changing a managed file, capture it into the checkout without changing the live file. For example:

```bash
cd ~/Projects/dotfiles
mise dot add --no-apply ~/.config/starship.toml
git diff -- config/.config/starship.toml
git add config/.config/starship.toml
git commit -m "fix(starship): update prompt configuration"
git push
```

Review the diff before staging. Git pushes committed changes; `mise dot add` alone does not update GitHub. Use `--dry-run` with `mise dot add --no-apply` to preview the capture.

## GitHub → local configuration

Update the checkout, preview what will change, and then apply it:

```bash
cd ~/Projects/dotfiles
git pull --ff-only
./scripts/dotfiles.sh diff
./scripts/dotfiles.sh apply
```

The helper defaults to the workstation profile. On WSL or a dev container, select the profile for both commands:

```bash
./scripts/dotfiles.sh wsl diff
./scripts/dotfiles.sh wsl apply
# Or use devcontainer in place of wsl.
```

Pulling updates the checkout; it does not apply files to your home directory. Review the diff and reconcile local changes before applying: the non-interactive apply can replace existing managed files. For entries explicitly listed in the active profile, pass a target path to `diff` and `apply` to limit the operation to that file.

## Add a configuration

For a new, non-sensitive file under your home directory, capture it and inspect where Mise places it:

```bash
cd ~/Projects/dotfiles
mise dot add --no-apply --dry-run ~/.config/example/config.toml
mise dot add --no-apply ~/.config/example/config.toml
git status --short
```

For files included in a profile's home group, Mise captures the file under `config/` using its home-relative path. Review the new file, then stage, commit, and push it as in the first section. A file excluded from a profile will not be deployed by that profile; update the appropriate file in `mise/` if you want that profile to manage it. Omarchy-only files need a workstation profile entry. Keep machine-specific state and secrets out of the repository.

## Mise documentation

- [Managing dotfiles](https://mise.jdx.dev/dotfiles.html) explains Mise's dotfile modes, groups, and configuration.
- [`mise dotfiles add`](https://mise.jdx.dev/cli/dotfiles/add.html) documents capturing files and adding new entries.
- [`mise dotfiles diff`](https://mise.jdx.dev/cli/dotfiles/diff.html) and [`mise dotfiles apply`](https://mise.jdx.dev/cli/dotfiles/apply.html) document previewing and applying changes.
