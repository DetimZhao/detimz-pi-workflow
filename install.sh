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
# from package skill resources. A file we have not installed before is never
# replaced; a file installed by an earlier run of this script is updated, since
# refusing there would make updates impossible.
manifest="$PI_AGENT_DIR/agents/.detimz-agents"
tmp_manifest="$manifest.tmp"
: > "$tmp_manifest"

hash_of() {
  shasum -a 256 "$1" | awk '{print $1}'
}

for source in "$ROOT"/agents/*.md; do
  name=$(basename "$source")
  target="$PI_AGENT_DIR/agents/$name"
  new_hash=$(hash_of "$source")

  if [ -e "$target" ]; then
    current_hash=$(hash_of "$target")
    if [ "$current_hash" != "$new_hash" ]; then
      previous_hash=$(awk -v n="$name" '$2 == n {print $1}' "$manifest" 2>/dev/null | head -1)
      if [ "$previous_hash" != "$current_hash" ]; then
        printf 'Refusing to replace agent not installed by this package: %s\n' "$target" >&2
        rm -f "$tmp_manifest"
        exit 1
      fi
      printf 'Updating agent installed by an earlier run: %s\n' "$target" >&2
    fi
  fi

  cp "$source" "$target"
  printf '%s %s\n' "$new_hash" "$name" >> "$tmp_manifest"
done

mv "$tmp_manifest" "$manifest"

printf 'Registered personal Pi package from %s\n' "$ROOT"
printf 'Installed workflow agents into %s\n' "$PI_AGENT_DIR/agents"
printf 'Start a fresh Pi process (or use /reload) to discover changes.\n'
