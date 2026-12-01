#!/usr/bin/env bash
set -euo pipefail

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PI_AGENT_DIR="${PI_AGENT_DIR:-$HOME/.pi/agent}"

# Register the repository as a normal local Pi package. This updates the
# existing Pi configuration; it does not install or replace Pi itself.
if command -v pi >/dev/null 2>&1; then
  pi install "$ROOT"
else
  printf 'Pi executable not found; install the package manually with: pi install %s\n' "$ROOT" >&2
  exit 1
fi

# Agents ship inside the package and are declared in package.json under
# pi.subagents, so the pi-subagents extension reads them straight from this
# repository. No files are written outside the repo: the package always serves
# its current contents, and a user's own guide.md/run.md takes precedence.
if ! grep -q 'pi-subagents' "$PI_AGENT_DIR/settings.json" 2>/dev/null; then
  printf 'Note: the workflow agents need the pi-subagents extension:\n' >&2
  printf '  pi install npm:@tintinweb/pi-subagents\n' >&2
fi

# Earlier versions of this installer copied the agents into the user agent
# directory. Remove those copies only when they are still byte-identical to what
# was copied, so an edited file is left alone with a warning.
legacy="$PI_AGENT_DIR/agents/.detimz-agents"
if [ -f "$legacy" ]; then
  while read -r hash name; do
    [ -n "$name" ] || continue
    target="$PI_AGENT_DIR/agents/$name"
    if [ ! -f "$target" ]; then
      continue
    fi
    if [ "$(shasum -a 256 "$target" | awk '{print $1}')" = "$hash" ]; then
      rm "$target"
      printf 'Removed copied agent now served by the package: %s\n' "$target"
    else
      printf 'Left edited copy in place (takes precedence over the package): %s\n' "$target" >&2
    fi
  done < "$legacy"
  rm "$legacy"
fi

printf 'Registered personal Pi package from %s\n' "$ROOT"
printf 'Workflow agents are provided by the package (pi.subagents)\n'
printf 'Start a fresh Pi process (or use /reload) to discover changes.\n'
