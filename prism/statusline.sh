#!/bin/bash
# Claude Code Statusline — Prism
# 纯黑底, 棱镜分光, 极致色差

input=$(cat)

MODEL=$(echo "$input" | jq -r '.model.display_name // "?"')
DIR=$(echo "$input" | jq -r '.workspace.current_dir // "~"')
PCT=$(echo "$input" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
TOTAL_IN=$(echo "$input" | jq -r '.context_window.total_input_tokens // 0')
TOTAL_OUT=$(echo "$input" | jq -r '.context_window.total_output_tokens // 0')
COST=$(echo "$input" | jq -r '.cost.total_cost_usd // 0')
DURATION_MS=$(echo "$input" | jq -r '.cost.total_duration_ms // 0')

FOLDER="${DIR##*/}"
[ -z "$FOLDER" ] && FOLDER="~"

BRANCH=""
if [ -d "$DIR/.git" ] || git -C "$DIR" rev-parse --git-dir >/dev/null 2>&1; then
  BRANCH=$(git -C "$DIR" branch --show-current 2>/dev/null)
  [ -z "$BRANCH" ] && BRANCH=$(git -C "$DIR" rev-parse --short HEAD 2>/dev/null)
fi

API_URL="${ANTHROPIC_BASE_URL:-api.anthropic.com}"
API_URL="${API_URL#https://}"
API_URL="${API_URL#http://}"
API_URL="${API_URL%/}"

fmt_tokens() {
  local t=$1
  if [ "$t" -ge 1000000 ]; then
    printf "%.1fM" "$(echo "$t / 1000000" | bc -l)"
  elif [ "$t" -ge 1000 ]; then
    printf "%.1fK" "$(echo "$t / 1000" | bc -l)"
  else
    echo "$t"
  fi
}

IN_FMT=$(fmt_tokens "$TOTAL_IN")
OUT_FMT=$(fmt_tokens "$TOTAL_OUT")

SECS=$((DURATION_MS / 1000))
if [ "$SECS" -ge 3600 ]; then
  DUR="$((SECS / 3600))h$((SECS % 3600 / 60))m"
elif [ "$SECS" -ge 60 ]; then
  DUR="$((SECS / 60))m$((SECS % 60))s"
else
  DUR="${SECS}s"
fi

COST_FMT=$(printf "\$%.2f" "$COST")

RST="\033[0m"
B="\033[1m"

# 棱镜七色
RED="\033[38;2;255;0;68m"
GRN="\033[38;2;0;255;119m"
YEL="\033[38;2;255;208;0m"
BLU="\033[38;2;0;119;255m"
MAG="\033[38;2;221;0;255m"
CYN="\033[38;2;0;221;255m"
WHT="\033[38;2;240;240;240m"
DIM="\033[38;2;80;80;90m"

# 上下文色: 绿 → 黄 → 红
if [ "$PCT" -ge 80 ]; then
  PC="${RED}"
elif [ "$PCT" -ge 50 ]; then
  PC="${YEL}"
else
  PC="${GRN}"
fi

S="${DIM}|${RST}"

L1="${B}${MAG}${MODEL}${RST} ${S} ${B}${CYN}${FOLDER}${RST}"
[ -n "$BRANCH" ] && L1+=" ${S} ${GRN}${BRANCH}${RST}"
L1+=" ${S} ${BLU}${API_URL}${RST}"

BAR_W=20
FILLED=$((PCT * BAR_W / 100))
[ "$FILLED" -gt "$BAR_W" ] && FILLED=$BAR_W
EMPTY=$((BAR_W - FILLED))

BAR="${PC}"
for ((i=0; i<FILLED; i++)); do BAR+="█"; done
BAR+="${DIM}"
for ((i=0; i<EMPTY; i++)); do BAR+="─"; done
BAR+="${RST}"

L2="${PC}${PCT}%${RST} ${BAR} ${DIM}${IN_FMT}/${OUT_FMT}${RST} ${S} ${YEL}${COST_FMT}${RST} ${S} ${BLU}${DUR}${RST}"

echo -e "$L1"
echo -e "$L2"
