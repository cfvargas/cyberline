# ◈ cyberline

**Cyberpunk status line for [Claude Code](https://docs.anthropic.com/en/docs/claude-code).**

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Shell: POSIX sh](https://img.shields.io/badge/shell-POSIX%20sh-green.svg)](#)
[![Platform: Linux | macOS | WSL](https://img.shields.io/badge/platform-Linux%20%7C%20macOS%20%7C%20WSL-purple.svg)](#compatibility)

```
┌─【my-project】──Opus 4.6──$1.20
├─ feature/add-auth *
└─◈ [▰▰▰▰▰▰▰▰▱▱▱▱▱▱▱▱▱▱▱▱] 50k/120k 41% OPTIMAL
```

## Demo

<!-- Add a screenshot or GIF of cyberline in action here.
     Save the image to docs/images/ and uncomment the line below:
     ![cyberline demo](docs/images/demo.gif)
-->

*Screenshot coming soon — install cyberline and see it live in your terminal.*

## Features

- Context window usage with 120k useful limit (model degrades after 100k)
- Neon color-coded status: `OPTIMAL` → `DEGRADING` → `MEMORY_OVERFLOW`
- Project name, model, session cost, git branch + dirty indicator
- Zero dependencies — no `jq`, no `node`, just POSIX `sh`
- 256-color neon palette (cyan, pink, purple, green, orange, red)

## Status Levels

| Status | Tokens | Color | Meaning |
|--------|--------|-------|---------|
| `◈ OPTIMAL` | < 100k | Green | Full model performance |
| `⚠ DEGRADING` | 100k–120k | Orange | Model losing context quality |
| `⛔ MEMORY_OVERFLOW` | > 120k | Red | Start a new chat |

## How It Works

cyberline configures the `statusLine` field in Claude Code's `settings.json` to run a shell script that outputs a formatted status bar. The script reads Claude Code's environment variables (project name, model, token count, cost) and renders them with neon colors directly in your terminal.

For more details on the `statusLine` API, see the [Claude Code documentation](https://docs.anthropic.com/en/docs/claude-code).

## Requirements

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) installed

## Compatibility

| Platform | Status |
|----------|--------|
| Linux | Supported |
| macOS | Supported |
| WSL | Supported |

## Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/cfvargas/cyberline/main/install-remote.sh | sh
```

## Manual Install

```bash
git clone https://github.com/cfvargas/cyberline.git
cd cyberline
./install.sh
```

Then restart Claude Code.

## Uninstall

```bash
~/.claude/cyberline-uninstall.sh
```

Or if you cloned the repo:

```bash
./uninstall.sh
```

## License

MIT
