#!/usr/bin/env bash
#
# Install these Pi skills globally, so every session can use them.
#
# Usage:
#   ./install.sh                 copy into ~/.pi/agent/skills
#   ./install.sh --link          symlink instead (live edits, no re-copy)
#   ./install.sh --target DIR    install somewhere else
#   ./install.sh --dry-run       show what would happen, change nothing
#
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${PI_SKILLS_DIR:-$HOME/.pi/agent/skills}"
MODE="copy"
DRY_RUN=0

# Top-level folders that are skills (or skill bundles) to install.
SKILLS=("create-skill" "duo-skills")

usage() { sed -n '3,10p' "$0" | sed 's/^# \{0,1\}//'; }

while [ $# -gt 0 ]; do
  case "$1" in
    --link)    MODE="link"; shift ;;
    --target)
      if [ $# -lt 2 ]; then
        echo "--target needs a folder" >&2
        usage
        exit 1
      fi
      TARGET="$2"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

TARGET="${TARGET%/}"
BACKUP_ROOT="${PI_SKILLS_BACKUP_DIR:-$(dirname "$TARGET")/skills-backup}"

echo "Repo:   $REPO_DIR"
echo "Target: $TARGET"
echo "Backup: $BACKUP_ROOT"
echo "Mode:   $MODE"
[ "$DRY_RUN" = 1 ] && echo "Dry run: nothing will be written"
echo

for name in "${SKILLS[@]}"; do
  src="$REPO_DIR/$name"
  dest="$TARGET/$name"

  if [ ! -d "$src" ]; then
    echo "Skip $name (not found at $src)"
    continue
  fi

  if [ "$DRY_RUN" = 1 ]; then
    echo "Would install $name -> $dest"
    continue
  fi

  mkdir -p "$TARGET"

  # Replacing an existing skill: keep one backup outside the scanned folder.
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mkdir -p "$BACKUP_ROOT"
    rm -rf "$BACKUP_ROOT/$name"-*
    backup="$BACKUP_ROOT/$name-$(date +%Y%m%d-%H%M%S)"
    if [ -e "$backup" ]; then
      backup="$backup-$$"
    fi
    mv "$dest" "$backup"
    echo "Backed up old $name to $backup"
  fi

  if [ "$MODE" = "link" ]; then
    ln -s "$src" "$dest"
    echo "Linked $name -> $src"
  else
    cp -R "$src" "$dest"
    find "$dest" -name '.DS_Store' -delete
    find "$dest" -type d -name '.duo' -prune -exec rm -rf {} +
    rm -rf "$dest/duo"
    echo "Copied $name -> $dest"
  fi
done

echo
echo "Done. Restart Pi sessions to pick up the skills."
