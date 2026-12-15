#!/usr/bin/env bash
set -euo pipefail
exec </dev/null

# shellcheck source=scripts/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

profile=workstation
case "${1:-}" in
  workstation|wsl|devcontainer) profile="$1"; shift ;;
esac

ensure_mise
if [[ "${1:-}" == apply ]]; then
  shift
  full_apply=true
  for arg in "$@"; do
    [[ "$arg" == -* ]] || full_apply=false
  done
  run_mise_profile "$profile" dot apply --yes "$@"
  if "$full_apply"; then
    run_variant_hook "$profile" "$@"
  fi
else
  run_mise_profile "$profile" dot "$@"
fi
