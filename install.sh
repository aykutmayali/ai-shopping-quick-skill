#!/usr/bin/env bash
# Installs the skill folders in ./skills into the skills directory of your coding agent.
# Copies files only. No network access. Never overwrites an existing skill unless you pass --force.
set -eu

usage() {
  cat <<'USAGE'
Usage: ./install.sh --agent claude|agents|cursor [--user | --project DIR] [--dry-run] [--force]

  --agent claude   Claude Code        (.claude/skills)
  --agent agents   Codex, and Cursor  (.agents/skills, read by both)
  --agent cursor   Cursor only        (.cursor/skills)
  --user           install for your user account (default)
  --project DIR    install into the project at DIR instead
  --dry-run        print what would be copied, change nothing
  --force          replace a skill folder that already exists

Install for the agent(s) you use. Installing for several can show the same skill twice.
USAGE
}

AGENT=""; SCOPE="user"; PROJECT=""; DRY=0; FORCE=0
while [ $# -gt 0 ]; do
  case "$1" in
    --agent) AGENT="${2:-}"; shift 2;;
    --user) SCOPE="user"; shift;;
    --project) SCOPE="project"; PROJECT="${2:-}"; shift 2;;
    --dry-run) DRY=1; shift;;
    --force) FORCE=1; shift;;
    -h|--help) usage; exit 0;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2;;
  esac
done

case "$AGENT" in
  claude) SUB=".claude/skills";;
  agents) SUB=".agents/skills";;
  cursor) SUB=".cursor/skills";;
  *) echo "Choose an agent with --agent claude|agents|cursor" >&2; usage >&2; exit 2;;
esac

if [ "$SCOPE" = "project" ]; then
  [ -n "$PROJECT" ] && [ -d "$PROJECT" ] || { echo "--project needs an existing directory" >&2; exit 2; }
  BASE="$PROJECT"
else
  BASE="${HOME:?HOME is not set}"
fi

HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="$BASE/$SUB"
found=0
for dir in "$HERE"/skills/*/; do
  [ -f "$dir/SKILL.md" ] || continue
  found=1
  name="$(basename "$dir")"
  target="$DEST/$name"
  if [ -e "$target" ] && [ "$FORCE" -ne 1 ]; then
    echo "SKIP  $target already exists (use --force to replace)"
    continue
  fi
  if [ "$DRY" -eq 1 ]; then
    echo "WOULD COPY  $dir -> $target"
  else
    mkdir -p "$DEST"
    rm -rf "$target"
    cp -R "$dir" "$target"
    echo "COPIED  $name -> $target"
  fi
done
[ "$found" -eq 1 ] || { echo "No skills found in $HERE/skills" >&2; exit 1; }
[ "$DRY" -eq 1 ] && echo "Dry run: nothing was changed." || echo "Done. Restart your agent session if it was open."
