#!/usr/bin/env bash
# make-worker.sh: create one Worker type (an agent file) for the team.
#
#   make-worker.sh "<model>" [level]   level: low | medium | high | xhigh | max (default: high)
#   make-worker.sh --clear             move all existing Worker types into a backup folder
#
# Examples:
#   make-worker.sh haiku xhigh                -> worker-haiku-xhigh            (Haiku - Xhigh)
#   make-worker.sh sonnet high                -> worker-sonnet-high            (Sonnet - High)
#   make-worker.sh "@router/deepseek" high    -> worker-router-deepseek-high   (Deepseek - High)
set -eu
DEST=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
HERE=$(cd "$(dirname "$0")" && pwd)
TPL=$HERE/worker.template.md
[ -f "$TPL" ] || TPL=$HERE/agents/worker.template.md
die() { echo "make-worker: $*" >&2; exit 1; }
cap() { printf '%s' "$1" | awk '{ print toupper(substr($0, 1, 1)) substr($0, 2) }'; }

mkdir -p "$DEST/agents"

if [ "${1:-}" = "--clear" ]; then
  bk=$DEST/teamcode/backup/$(date '+%Y%m%d-%H%M%S')
  for f in "$DEST"/agents/worker.md "$DEST"/agents/worker-*.md; do
    [ -f "$f" ] || continue
    grep -q '^description: Team Worker' "$f" || continue
    mkdir -p "$bk"; mv "$f" "$bk/"; echo "moved to backup: $f"
  done
  exit 0
fi

[ $# -ge 1 ] || die 'usage: make-worker.sh "<model>" [low|medium|high|xhigh|max]'
[ -f "$TPL" ] || die "template not found: $TPL"
model=$1
level=$(printf '%s' "${2:-high}" | tr '[:upper:]' '[:lower:]')
case $level in
  low|medium|high|xhigh|max) ;;
  *) die "bad level: $level (use low, medium, high, xhigh or max)" ;;
esac
case $model in
  *'"'*|*'\'*|'') die "bad model name: $model" ;;
esac
# Claude Code's short names are lower-case. Any other name is kept exactly as typed.
lower=$(printf '%s' "$model" | tr '[:upper:]' '[:lower:]')
case $lower in
  haiku|sonnet|opus|fable) model=$lower ;;
esac

slug=$(printf '%s' "$model" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9][^a-z0-9]*/-/g; s/^-//; s/-$//')
[ -n "$slug" ] || die "bad model name: $model"
type="worker-$slug-$level"
short=${model##*/}; short=${short#@}; short=${short#claude-}
label="$(cap "$short") - $(cap "$level")"

T=$type M=$model E=$level L=$label awk '
  function rep(s, a, b,   i, out) {
    out = ""
    while ((i = index(s, a)) > 0) { out = out substr(s, 1, i - 1) b; s = substr(s, i + length(a)) }
    return out s
  }
  {
    line = $0
    line = rep(line, "__TYPE__", ENVIRON["T"]); line = rep(line, "__MODEL__", ENVIRON["M"])
    line = rep(line, "__EFFORT__", ENVIRON["E"]); line = rep(line, "__LABEL__", ENVIRON["L"])
    print line
  }' "$TPL" > "$DEST/agents/$type.md"

echo "$type · $label · model $model · level $level"
