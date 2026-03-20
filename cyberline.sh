#!/bin/sh
# ╔═══════════════════════════════════════════════════╗
# ║  cyberline — cyberpunk status line for Claude Code ║
# ║  No jq dependency — uses grep/sed to parse JSON    ║
# ╚═══════════════════════════════════════════════════╝

input=$(cat)

# ── JSON parser (no jq needed) ──────────────────────
get_field() {
  echo "$input" | grep -o "\"$1\":[^,}]*" | head -1 | sed "s/\"$1\"://;s/\"//g;s/ //g"
}

get_after() {
  echo "$input" | sed "s/.*\"$1\"://" | grep -o "\"$2\":[^,}]*" | head -1 | sed "s/\"$2\"://;s/\"//g;s/ //g"
}

# ── Data extraction ─────────────────────────────────
cwd=$(get_after "workspace" "current_dir")
[ -z "$cwd" ] && cwd=$(get_field "cwd")
[ -z "$cwd" ] && cwd="$PWD"
dir=$(basename "$cwd")

ctx_pct=$(get_after "context_window" "used_percentage")
ctx_size=$(get_after "context_window" "context_window_size")
[ -z "$ctx_pct" ] && ctx_pct=0
[ -z "$ctx_size" ] && ctx_size=0

model=$(get_after "model" "display_name")
[ -z "$model" ] && model="Claude"

cost=$(get_after "cost" "total_cost_usd")
[ -z "$cost" ] && cost="0"
cost_int=$(echo "$cost" | sed 's/\..*//')
cost_dec=$(echo "$cost" | sed 's/[^.]*\.//;s/^\(..\).*/\1/')
[ "$cost_int" = "$cost" ] && cost_dec="00"
cost_fmt="${cost_int}.${cost_dec}"

branch=""
dirty=""
if [ -d "$cwd" ] && git_branch=$(git -C "$cwd" symbolic-ref --short HEAD 2>/dev/null); then
  branch="$git_branch"
  if [ -n "$(git -C "$cwd" status --porcelain 2>/dev/null)" ]; then
    dirty="*"
  fi
fi

# ── Neon palette (256-color ANSI) ───────────────────
NEON_CYAN="\033[38;5;51m"
NEON_PINK="\033[38;5;198m"
NEON_GREEN="\033[38;5;46m"
NEON_YELLOW="\033[38;5;226m"
NEON_RED="\033[38;5;196m"
NEON_PURPLE="\033[38;5;141m"
NEON_ORANGE="\033[38;5;208m"
DIM="\033[2m"
BOLD="\033[1m"
RESET="\033[0m"

# ── Context threshold (degrades after 100k) ────────
MAX_USEFUL=120000

if [ "$ctx_size" -gt 0 ] 2>/dev/null; then
  used_tokens=$(( ctx_size * ctx_pct / 100 ))
  used_k=$(( used_tokens / 1000 ))
  max_k=$(( MAX_USEFUL / 1000 ))
  useful_pct=$(( used_tokens * 100 / MAX_USEFUL ))
  [ "$useful_pct" -gt 100 ] && useful_pct=100
else
  used_tokens=0
  used_k=0
  max_k=120
  useful_pct=0
fi

if [ "$used_tokens" -ge "$MAX_USEFUL" ] 2>/dev/null; then
  BAR_COLOR="$NEON_RED"
  STATUS_ICON="⛔"
  STATUS_MSG="MEMORY_OVERFLOW"
elif [ "$used_tokens" -ge 100000 ] 2>/dev/null; then
  BAR_COLOR="$NEON_ORANGE"
  STATUS_ICON="⚠"
  STATUS_MSG="DEGRADING"
else
  BAR_COLOR="$NEON_GREEN"
  STATUS_ICON="◈"
  STATUS_MSG="OPTIMAL"
fi

# ── Progress bar (20 chars) ─────────────────────────
if [ "$useful_pct" -gt 0 ] 2>/dev/null; then
  filled=$(( useful_pct / 5 ))
else
  filled=0
fi
[ "$filled" -gt 20 ] && filled=20
empty=$(( 20 - filled ))
bar=""
i=0; while [ $i -lt $filled ]; do bar="${bar}▰"; i=$((i+1)); done
i=0; while [ $i -lt $empty ];  do bar="${bar}▱"; i=$((i+1)); done

# ── Render ──────────────────────────────────────────
line1="${DIM}${NEON_CYAN}┌─${RESET}"
line1="${line1}${BOLD}${NEON_PINK}【${RESET}${BOLD}${NEON_CYAN}${dir}${RESET}${BOLD}${NEON_PINK}】${RESET}"
line1="${line1}${DIM}${NEON_CYAN}──${RESET}"
line1="${line1}${DIM}${NEON_PURPLE}${model}${RESET}"
line1="${line1}${DIM}${NEON_CYAN}──${RESET}"
line1="${line1}${NEON_GREEN}\$${cost_fmt}${RESET}"

if [ -n "$branch" ]; then
  line2="${DIM}${NEON_CYAN}├─${RESET}"
  line2="${line2}${NEON_PINK} ${branch}${RESET}"
  if [ -n "$dirty" ]; then
    line2="${line2}${NEON_YELLOW} ${dirty}${RESET}"
  fi
else
  line2=""
fi

line3="${DIM}${NEON_CYAN}└─${RESET}"
line3="${line3}${BAR_COLOR}${STATUS_ICON} ${RESET}"
line3="${line3}${DIM}${NEON_CYAN}[${RESET}"
line3="${line3}${BAR_COLOR}${bar}${RESET}"
line3="${line3}${DIM}${NEON_CYAN}]${RESET} "
line3="${line3}${BAR_COLOR}${BOLD}${used_k}k${RESET}${DIM}${NEON_CYAN}/${max_k}k${RESET} "
line3="${line3}${BAR_COLOR}${useful_pct}%${RESET} "
line3="${line3}${DIM}${BAR_COLOR}${STATUS_MSG}${RESET}"

if [ -n "$line2" ]; then
  printf "%b\n%b\n%b" "$line1" "$line2" "$line3"
else
  printf "%b\n%b" "$line1" "$line3"
fi
