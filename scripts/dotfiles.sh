#!/usr/bin/env bash
set -euo pipefail
exec </dev/null

# shellcheck source=scripts/mise.sh
source "$(dirname "${BASH_SOURCE[0]}")/mise.sh"

profile=workstation
case "${1:-}" in
  workstation|wsl|devcontainer) profile="$1"; shift ;;
esac

ensure_mise
if [[ "${1:-}" == apply ]]; then
  install_workspace_plugin "$profile" "$@"
  shift
  run_mise_profile "$profile" dot apply --yes "$@"
  full_apply=true
  for arg in "$@"; do
    [[ "$arg" == -* ]] || full_apply=false
  done
  if "$full_apply"; then
    configure_omarchy_dock "$profile" "$@"
  fi
else
  run_mise_profile "$profile" dot "$@"
fi
