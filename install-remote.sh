#!/bin/sh
# ╔═══════════════════════════════════════════════════╗
# ║  cyberline remote installer                        ║
# ║  curl -fsSL <url>/install-remote.sh | sh           ║
# ╚═══════════════════════════════════════════════════╝

set -e

REPO="https://raw.githubusercontent.com/cfvargas/cyberline/main"
CLAUDE_DIR="$HOME/.claude"
TARGET="$CLAUDE_DIR/cyberline.sh"
UNINSTALL="$CLAUDE_DIR/cyberline-uninstall.sh"
SETTINGS="$CLAUDE_DIR/settings.json"

echo ""
echo "\033[38;5;51m  ┌──────────────────────────────────┐\033[0m"
echo "\033[38;5;51m  │\033[0m \033[1m\033[38;5;198m◈ cyberline\033[0m \033[2minstaller\033[0m              \033[38;5;51m│\033[0m"
echo "\033[38;5;51m  │\033[0m \033[2mcyberpunk status line for claude\033[0m \033[38;5;51m│\033[0m"
echo "\033[38;5;51m  └──────────────────────────────────┘\033[0m"
echo ""

# Ensure ~/.claude exists
mkdir -p "$CLAUDE_DIR"

# Download cyberline.sh
echo "\033[38;5;51m  ↓\033[0m Downloading cyberline.sh..."
curl -fsSL "$REPO/cyberline.sh" -o "$TARGET"
chmod +x "$TARGET"
echo "\033[38;5;46m  ✓\033[0m Installed → $TARGET"

# Download uninstaller
curl -fsSL "$REPO/uninstall.sh" -o "$UNINSTALL"
chmod +x "$UNINSTALL"
echo "\033[38;5;46m  ✓\033[0m Uninstaller → $UNINSTALL"

# Update settings.json
if [ -f "$SETTINGS" ]; then
  if grep -q '"statusLine"' "$SETTINGS"; then
    sed -i.bak "s|\"command\":.*\"sh .*\"|\"command\": \"sh $TARGET\"|" "$SETTINGS"
    rm -f "$SETTINGS.bak"
    echo "\033[38;5;46m  ✓\033[0m Updated statusLine in settings.json"
  else
    # Handle both empty {} and non-empty {…} objects
    if grep -q '^{}$\|^{ *}$' "$SETTINGS"; then
      printf '{\n  "statusLine": {"type": "command", "command": "sh %s"}\n}\n' "$TARGET" > "$SETTINGS"
    else
      sed -i.bak "s|}$|,\"statusLine\":{\"type\":\"command\",\"command\":\"sh $TARGET\"}}|" "$SETTINGS"
      rm -f "$SETTINGS.bak"
    fi
    echo "\033[38;5;46m  ✓\033[0m Added statusLine to settings.json"
  fi
else
  cat > "$SETTINGS" << EOF
{
  "statusLine": {
    "type": "command",
    "command": "sh $TARGET"
  }
}
EOF
  echo "\033[38;5;46m  ✓\033[0m Created settings.json"
fi

echo ""
echo "\033[38;5;51m  ┌──────────────────────────────────┐\033[0m"
echo "\033[38;5;51m  │\033[0m \033[38;5;46m Done!\033[0m Restart Claude Code.        \033[38;5;51m│\033[0m"
echo "\033[38;5;51m  │\033[0m                                  \033[38;5;51m│\033[0m"
echo "\033[38;5;51m  │\033[0m \033[2mUninstall:\033[0m                       \033[38;5;51m│\033[0m"
echo "\033[38;5;51m  │\033[0m \033[38;5;141m  ~/.claude/cyberline-uninstall.sh\033[0m\033[38;5;51m│\033[0m"
echo "\033[38;5;51m  └──────────────────────────────────┘\033[0m"
echo ""
