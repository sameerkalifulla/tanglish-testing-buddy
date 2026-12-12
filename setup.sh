#!/usr/bin/env bash
set -e

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills/tanglish-testing-buddy"

mkdir -p .agent/skills "$HOME/.gemini/antigravity/skills" "$HOME/.claude/skills"
cp -r "$SKILL_DIR" .agent/skills/
cp -r "$SKILL_DIR" "$HOME/.gemini/antigravity/skills/"
cp -r "$SKILL_DIR" "$HOME/.claude/skills/"

echo "Installed 5-in-1 tanglish-testing-buddy to Antigravity (workspace + global) and Claude Code."
