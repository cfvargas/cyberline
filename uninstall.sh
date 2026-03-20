#!/bin/sh
# cyberline uninstaller

CLAUDE_DIR="$HOME/.claude"
TARGET="$CLAUDE_DIR/cyberline.sh"
SETTINGS="$CLAUDE_DIR/settings.json"

echo ""
echo "\033[38;5;198m  ◈ cyberline\033[0m \033[2muninstaller\033[0m"
echo ""

if [ -f "$TARGET" ]; then
  rm "$TARGET"
  echo "\033[38;5;46m  ✓\033[0m Removed $TARGET"
else
  echo "\033[38;5;226m  ⚠\033[0m $TARGET not found"
fi

if [ -f "$SETTINGS" ] && grep -q '"statusLine"' "$SETTINGS"; then
  echo "\033[38;5;226m  ⚠\033[0m Remove the \"statusLine\" block from $SETTINGS manually"
fi

echo ""
echo "\033[2m  Restart Claude Code to apply changes.\033[0m"
echo ""
