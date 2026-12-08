#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=scripts/mise.sh
source "$(dirname "${BASH_SOURCE[0]}")/mise.sh"

profile=workstation
case "${1:-}" in
  workstation|wsl|devcontainer) profile="$1"; shift ;;
esac

ensure_mise
if [[ "${1:-}" == apply ]]; then
  install_workspace_plugin "$profile" "$@"
fi
run_mise_profile "$profile" dot "$@"
