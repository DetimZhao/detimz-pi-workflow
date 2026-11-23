#!/usr/bin/env bash
set -euo pipefail

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PI_AGENT_DIR="${PI_AGENT_DIR:-$HOME/.pi/agent}"
mkdir -p "$PI_AGENT_DIR/agents"

# Register the repository as a normal local Pi package. This updates the
# existing Pi configuration; it does not install or replace Pi itself.
if command -v pi >/dev/null 2>&1; then
  pi install "$ROOT"
else
  printf 'Pi executable not found; install the package manually with: pi install %s\n' "$ROOT" >&2
  exit 1
fi

# Agents are discovered from Pi's standard user agent directory rather than
# from package skill resources. Copy only these two files and never overwrite a
# pre-existing agent with the same name.
for source in "$ROOT"/agents/*.md; do
  target="$PI_AGENT_DIR/agents/$(basename "$source")"
  if [ -e "$target" ]; then
    if ! cmp -s "$source" "$target"; then
      printf 'Refusing to replace existing agent: %s\n' "$target" >&2
      exit 1
    fi
  else
    cp "$source" "$target"
  fi
done

printf 'Registered personal Pi package from %s\n' "$ROOT"
printf 'Installed workflow agents into %s/agents\n' "$PI_AGENT_DIR/agents"
printf 'Start a fresh Pi process (or use /reload) to discover changes.\n'
