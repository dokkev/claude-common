#!/usr/bin/env bash
# Link this repository into ~/.claude: every pstack skill into ~/.claude/skills/, pstack's docs to ~/.claude/docs
# (the skills link to ../../docs), and CLAUDE.md to ~/.claude/CLAUDE.md. Safe to rerun; never overwrites a real
# file or directory, only its own links.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
link() {  # link <target> <link path>
  if [ -L "$2" ]; then ln -sfn "$1" "$2"
  elif [ -e "$2" ]; then echo "skip $2: exists and is not a link" >&2
  else ln -s "$1" "$2"; fi
}
mkdir -p ~/.claude/skills
for skill in "$here"/skills/*/; do link "${skill%/}" ~/.claude/skills/"$(basename "$skill")"; done
link "$here/docs" ~/.claude/docs
link "$here/CLAUDE.md" ~/.claude/CLAUDE.md
echo "linked $(ls -d "$here"/skills/*/ | wc -l) skills, docs and CLAUDE.md into ~/.claude"
