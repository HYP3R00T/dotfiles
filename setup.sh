#!/usr/bin/env bash
set -euo pipefail

variant=devcontainer
case "${1:-}" in
  workstation|wsl|devcontainer) variant="$1"; shift ;;
  --*|"") ;;
  *) echo "Unknown variant: $1" >&2; exit 1 ;;
esac

use_checkout() {
  local repo_url="https://github.com/HYP3R00T/dotfiles.git"
  local checkout="$HOME/Projects/dotfiles" origin
  if [[ ! -e "$checkout" ]]; then
    GIT_TERMINAL_PROMPT=0 GIT_ASKPASS=/bin/false SSH_ASKPASS=/bin/false \
      git clone "$repo_url" "$checkout" </dev/null
  fi
  origin="$(git -C "$checkout" remote get-url origin 2>/dev/null || true)"
  case "$origin" in
    https://github.com/HYP3R00T/dotfiles|https://github.com/HYP3R00T/dotfiles.git|git@github.com:HYP3R00T/dotfiles.git) ;;
    *) echo "$checkout is not a checkout of HYP3R00T/dotfiles." >&2; exit 1 ;;
  esac
  if [[ ! -f "$checkout/scripts/common.sh" || ! -d "$checkout/config" ]]; then
    echo "Update the dotfiles checkout at $checkout and retry." >&2
    exit 1
  fi
  exec bash "$checkout/setup.sh" "$variant" "$@"
}

script_dir=""
if [[ -n "${BASH_SOURCE[0]:-}" ]]; then
  script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi
if [[ -z "$script_dir" || ! -f "$script_dir/scripts/common.sh" || ! -d "$script_dir/config" ]]; then
  use_checkout "$@"
fi

# shellcheck source=scripts/common.sh
source "$script_dir/scripts/common.sh"

ensure_mise
if [[ "${1:-}" == --dotfiles-only ]]; then
  shift
  run_mise_profile "$variant" dot apply --yes "$@"
else
  run_mise_profile "$variant" bootstrap --yes "$@"
  configure_login_shell "$@"
fi
run_variant_hook "$variant" "$@"
