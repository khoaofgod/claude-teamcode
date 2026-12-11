#!/usr/bin/env bash
# install.sh: copy the team files into ~/.claude (or $CLAUDE_CONFIG_DIR).
# Safe to run again: it replaces only its own files, and moves files from older versions into a backup folder.
set -eu
SRC=$(cd "$(dirname "$0")" && pwd)
DEST=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
BK=$DEST/teamcode/backup/$(date '+%Y%m%d-%H%M%S')
mkdir -p "$DEST/agents" "$DEST/skills" "$DEST/teamcode"

keep() { # move a file from an older version into the backup folder
  if [ -e "$1" ]; then mkdir -p "$BK"; mv "$1" "$BK/"; echo "moved to backup: $1"; fi
}
keep "$DEST/team-tickets.md"
keep "$DEST/team-design.md"
if [ -f "$DEST/agents/worker.md" ] && grep -q '^description: Team Worker' "$DEST/agents/worker.md"; then
  keep "$DEST/agents/worker.md"
fi

cp "$SRC/tk" "$DEST/tk"; chmod +x "$DEST/tk"
cp "$SRC/rules/team-manager.md" "$DEST/team-manager.md"
cp "$SRC/agents/worker.template.md" "$DEST/teamcode/worker.template.md"
cp "$SRC/make-worker.sh" "$DEST/teamcode/make-worker.sh"; chmod +x "$DEST/teamcode/make-worker.sh"

n=0
for d in "$SRC"/skills/tc-*; do
  [ -d "$d" ] || continue
  name=$(basename "$d")
  rm -rf "$DEST/skills/$name"
  cp -R "$d" "$DEST/skills/$name"
  n=$((n + 1))
done

echo "installed into $DEST: tk, team-manager.md, teamcode/ and $n skills"
echo "next: create the Worker types with $DEST/teamcode/make-worker.sh, then finish the README steps"
