#!/usr/bin/env bash
set -euo pipefail

export CI=1 GIT_TERMINAL_PROMPT=0
export GIT_ASKPASS=/bin/false SSH_ASKPASS=/bin/false SUDO_ASKPASS=/bin/false

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

run_variant_hook() {
  local profile="$1" arg
  shift
  for arg in "$@"; do
    [[ "$arg" != --dry-run ]] || return 0
  done
  bash "$repo_dir/scripts/variants/$profile.sh" "$@" </dev/null
}

configure_login_shell() {
  local user current arg
  for arg in "$@"; do
    if [[ "$arg" == --dry-run ]]; then
      echo "Would set the login shell to /usr/bin/zsh if needed."
      return 0
    fi
  done
  user="$(id -un)"
  current="$(getent passwd "$user" | cut -d: -f7)"
  [[ "$current" != /usr/bin/zsh ]] || return 0
  if [[ $(id -u) == 0 ]]; then
    chsh -s /usr/bin/zsh "$user" </dev/null
  elif ! sudo -n chsh -s /usr/bin/zsh "$user" </dev/null; then
    echo "Cannot set the login shell: passwordless sudo is required." >&2
    return 1
  fi
}

ensure_mise() {
  if command -v mise >/dev/null; then
    mise_bin="$(command -v mise)"
  else
    echo "Installing mise..."
    curl -fsSL https://mise.run | sh
    mise_bin="$HOME/.local/bin/mise"
  fi

  local version
  version="$("$mise_bin" --version)"
  if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+ ]]; then
    echo "Could not determine the mise version: $version" >&2
    return 1
  fi
  if [[ "$(printf '%s\n' 2026.11.12 "${BASH_REMATCH[0]}" | sort -V | head -n 1)" != 2026.11.12 ]]; then
    echo "mise 2026.11.12 or newer is required. Update mise and try again." >&2
    return 1
  fi
}

run_mise_profile() {
  local profile="$1"
  shift

  local mise_dir="$repo_dir/mise"
  local config="mise.$profile.toml"
  local -a env_args=()
  if [[ "$profile" == workstation && -f /usr/share/omarchy/default/hypr/omarchy.lua ]]; then
    env_args=(-E omarchy)
  fi

  "$mise_bin" trust "$mise_dir/$config" </dev/null
  env -u MISE_ENV MISE_OVERRIDE_CONFIG_FILENAMES="$config" DEBIAN_FRONTEND=noninteractive \
    "$mise_bin" -C "$mise_dir" "${env_args[@]}" "$@" </dev/null
}
