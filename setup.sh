#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="tanglish-testing-buddy"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/skills/$SKILL_NAME"
VERSION="1.1.0"
MIN_NODE_MAJOR=18

DRY_RUN=false
UNINSTALL=false
FORCE=false
WORKSPACE_ONLY=false
USER_ONLY=false

usage() {
  cat <<EOF
Tanglish Testing Buddy Installer v$VERSION

Usage: ./setup.sh [OPTIONS]

Options:
  --dry-run          Preview actions without modifying files
  --uninstall        Remove installed skill directories
  --force            Overwrite customized existing skill installations
  --workspace-only   Install/uninstall only in ./.agent/skills
  --user-only        Install/uninstall only in user global directories
  -h, --help         Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) DRY_RUN=true; shift ;;
    --uninstall) UNINSTALL=true; shift ;;
    --force) FORCE=true; shift ;;
    --workspace-only) WORKSPACE_ONLY=true; shift ;;
    --user-only) USER_ONLY=true; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

if $WORKSPACE_ONLY && $USER_ONLY; then
  echo "Error: --workspace-only and --user-only cannot be used together." >&2
  exit 1
fi

if [[ ! -d "$SOURCE_DIR" ]] || [[ ! -f "$SOURCE_DIR/SKILL.md" ]]; then
  echo "Error: Skill source not found at $SOURCE_DIR" >&2
  exit 1
fi

check_prerequisites() {
  echo "Checking prerequisites..."
  if command -v node >/dev/null 2>&1; then
    local node_ver
    node_ver="$(node -v | sed 's/^v//')"
    local node_major="${node_ver%%.*}"
    echo "  [OK] node v$node_ver"
    if [[ "$node_major" -lt "$MIN_NODE_MAJOR" ]]; then
      echo "  [WARN] Node.js >= $MIN_NODE_MAJOR is recommended (found v$node_ver)."
    fi
  else
    echo "  [WARN] node not found. Install Node.js >= $MIN_NODE_MAJOR."
  fi

  if command -v npx >/dev/null 2>&1; then
    echo "  [OK] npx $(npx --version 2>/dev/null || echo 'available')"
  else
    echo "  [WARN] npx not found."
  fi

  if command -v npx >/dev/null 2>&1 && npx --no-install @playwright/cli --version >/dev/null 2>&1; then
    local pw_ver
    pw_ver="$(npx --no-install @playwright/cli --version 2>/dev/null || echo 'unknown')"
    echo "  [OK] @playwright/cli $pw_ver"
  elif command -v playwright-cli >/dev/null 2>&1; then
    echo "  [OK] playwright-cli $(playwright-cli --version 2>/dev/null || echo 'available')"
  else
    echo "  [WARN] @playwright/cli not detected. Install with: npm install -g @playwright/cli"
  fi
}

TARGETS=()
if ! $USER_ONLY; then
  TARGETS+=("$PWD/.agent/skills/$SKILL_NAME")
fi
if ! $WORKSPACE_ONLY; then
  TARGETS+=("$HOME/.gemini/antigravity/skills/$SKILL_NAME")
  TARGETS+=("$HOME/.claude/skills/$SKILL_NAME")
  TARGETS+=("$HOME/.agents/skills/$SKILL_NAME")
fi

compute_tree_hash() {
  local dir="$1"
  if [[ ! -d "$dir" ]]; then
    echo ""
    return
  fi
  (cd "$dir" && find . -type f ! -name ".skill-manifest.sha256" | sort | xargs sha256sum 2>/dev/null | sha256sum | awk '{print $1}') || echo ""
}

has_custom_modifications() {
  local target="$1"
  local manifest="$target/.skill-manifest.sha256"
  if [[ ! -d "$target" ]]; then
    return 1
  fi
  if [[ ! -f "$manifest" ]]; then
    # Existing directory without manifest may be customized
    return 0
  fi
  local recorded current
  recorded="$(cat "$manifest")"
  current="$(compute_tree_hash "$target")"
  [[ "$recorded" != "$current" ]]
}

if $UNINSTALL; then
  echo "Uninstalling $SKILL_NAME..."
  for target in "${TARGETS[@]}"; do
    if [[ -d "$target" ]]; then
      if $DRY_RUN; then
        echo "  [DRY-RUN] Would remove: $target"
      else
        rm -rf "$target"
        echo "  [REMOVED] $target"
      fi
    else
      echo "  [SKIP] Not installed: $target"
    fi
  done
  exit 0
fi

check_prerequisites
echo ""
echo "Installing $SKILL_NAME v$VERSION..."

SOURCE_HASH="$(compute_tree_hash "$SOURCE_DIR")"

for target in "${TARGETS[@]}"; do
  parent_dir="$(dirname "$target")"
  if [[ -d "$target" ]] && has_custom_modifications "$target" && ! $FORCE; then
    echo "  [SKIP] Customized files detected at $target (use --force to overwrite)."
    continue
  fi

  if $DRY_RUN; then
    echo "  [DRY-RUN] Would sync $SOURCE_DIR -> $target"
  else
    mkdir -p "$parent_dir"
    # Cleanly remove stale files before copying new version
    rm -rf "$target"
    cp -R "$SOURCE_DIR" "$target"
    if [[ -n "$SOURCE_HASH" ]]; then
      printf '%s\n' "$SOURCE_HASH" > "$target/.skill-manifest.sha256"
    fi
    echo "  [INSTALLED] $target"
  fi
done

echo "Done."
