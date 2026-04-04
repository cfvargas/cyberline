#!/bin/sh
# ╔═══════════════════════════════════════════════════╗
# ║  cyberline installer                               ║
# ║  Cyberpunk status line for Claude Code             ║
# ╚═══════════════════════════════════════════════════╝

set -e

CLAUDE_DIR="$HOME/.claude"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPT_NAME="cyberline.sh"
TARGET="$CLAUDE_DIR/$SCRIPT_NAME"
SETTINGS="$CLAUDE_DIR/settings.json"

echo ""
echo "\033[38;5;51m  ┌──────────────────────────────────┐\033[0m"
echo "\033[38;5;51m  │\033[0m \033[1m\033[38;5;198m◈ cyberline\033[0m \033[2minstaller\033[0m              \033[38;5;51m│\033[0m"
echo "\033[38;5;51m  │\033[0m \033[2mcyberpunk status line for claude\033[0m \033[38;5;51m│\033[0m"
echo "\033[38;5;51m  └──────────────────────────────────┘\033[0m"
echo ""

# Ensure ~/.claude exists
mkdir -p "$CLAUDE_DIR"

# Copy script
cp "$SCRIPT_DIR/$SCRIPT_NAME" "$TARGET"
chmod +x "$TARGET"
echo "\033[38;5;46m  ✓\033[0m Installed $SCRIPT_NAME → $TARGET"

# Update settings.json
if [ -f "$SETTINGS" ]; then
  # Check if statusLine already exists
  if grep -q '"statusLine"' "$SETTINGS"; then
    # Replace existing statusLine command (matches any command value, not just "sh ...")
    sed -i.bak 's|"command":[ ]*"[^"]*"|"command": "sh '"$TARGET"'"|' "$SETTINGS"
    if diff -q "$SETTINGS" "$SETTINGS.bak" > /dev/null 2>&1; then
      rm -f "$SETTINGS.bak"
      echo "\033[38;5;196m  ✗\033[0m Failed to update statusLine in $SETTINGS (sed made no changes)"
      exit 1
    fi
    rm -f "$SETTINGS.bak"
    echo "\033[38;5;46m  ✓\033[0m Updated statusLine in $SETTINGS"
  else
    # Add statusLine before the last closing brace
    # Handle both empty {} and non-empty {…} objects
    if grep -q '^{}$\|^{ *}$' "$SETTINGS"; then
      printf '{\n  "statusLine": {"type": "command", "command": "sh %s"}\n}\n' "$TARGET" > "$SETTINGS"
    else
      sed -i.bak "s|}$|,\"statusLine\":{\"type\":\"command\",\"command\":\"sh $TARGET\"}}|" "$SETTINGS"
      rm -f "$SETTINGS.bak"
    fi
    echo "\033[38;5;46m  ✓\033[0m Added statusLine to $SETTINGS"
  fi
else
  # Create minimal settings.json
  cat > "$SETTINGS" << EOF
{
  "statusLine": {
    "type": "command",
    "command": "sh $TARGET"
  }
}
EOF
  echo "\033[38;5;46m  ✓\033[0m Created $SETTINGS with statusLine"
fi

echo ""
echo "\033[38;5;51m  ┌──────────────────────────────────┐\033[0m"
echo "\033[38;5;51m  │\033[0m \033[38;5;46m Done!\033[0m Restart Claude Code to      \033[38;5;51m│\033[0m"
echo "\033[38;5;51m  │\033[0m see your new status line.         \033[38;5;51m│\033[0m"
echo "\033[38;5;51m  └──────────────────────────────────┘\033[0m"
echo ""
