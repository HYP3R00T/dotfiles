#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=scripts/common.sh
source "$repo_dir/scripts/common.sh"
ensure_mise
"$mise_bin" trust "$repo_dir/mise.toml" </dev/null
"$mise_bin" -C "$repo_dir" install </dev/null
exec bash "$repo_dir/setup.sh" devcontainer
