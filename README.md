# ◈ cyberline

Cyberpunk status line for [Claude Code](https://docs.anthropic.com/en/docs/claude-code).

```
┌─【my-project】──Opus 4.6──$1.20
├─ feature/add-auth *
└─◈ [▰▰▰▰▰▰▰▰▱▱▱▱▱▱▱▱▱▱▱▱] 50k/120k 41% OPTIMAL
```

## Features

- Context window usage with 120k useful limit (model degrades after 100k)
- Neon color-coded status: `OPTIMAL` → `DEGRADING` → `MEMORY_OVERFLOW`
- Project name, model, session cost, git branch + dirty indicator
- Zero dependencies — no `jq`, no `node`, just POSIX `sh`
- 256-color neon palette (cyan, pink, purple, green, orange, red)

## Status levels

| Status | Tokens | Color | Meaning |
|--------|--------|-------|---------|
| `◈ OPTIMAL` | < 100k | Green | Full model performance |
| `⚠ DEGRADING` | 100k–120k | Orange | Model losing context quality |
| `⛔ MEMORY_OVERFLOW` | > 120k | Red | Start a new chat |

## Quick install

```bash
curl -fsSL https://raw.githubusercontent.com/cfvargas/cyberline/main/install-remote.sh | sh
```

## Manual install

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
