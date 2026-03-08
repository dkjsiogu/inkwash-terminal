#!/bin/bash
# Claude Code Statusline — 水墨
# 宣纸底, 墨字, 朱印警告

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

# 墨色 (暗→亮, 在宣纸上)
NONG="\033[38;2;42;37;32m"       # 浓墨
ZHONG="\033[38;2;106;101;96m"    # 重墨
DAN="\033[38;2;158;154;146m"     # 淡墨
QING="\033[38;2;208;203;195m"    # 清墨 (几乎隐入纸色)
ZHUYIN="\033[38;2;255;0;110m"    # 朱印

if [ "$PCT" -ge 80 ]; then
  PC="${ZHUYIN}"
else
  PC="${NONG}"
fi

S="${DAN}|${RST}"

L1="${B}${NONG}${MODEL}${RST} ${S} ${NONG}${FOLDER}${RST}"
[ -n "$BRANCH" ] && L1+=" ${S} ${ZHONG}${BRANCH}${RST}"
L1+=" ${S} ${DAN}${API_URL}${RST}"

BAR_W=20
FILLED=$((PCT * BAR_W / 100))
[ "$FILLED" -gt "$BAR_W" ] && FILLED=$BAR_W
EMPTY=$((BAR_W - FILLED))

BAR="${PC}"
for ((i=0; i<FILLED; i++)); do BAR+="█"; done
BAR+="${QING}"
for ((i=0; i<EMPTY; i++)); do BAR+="─"; done
BAR+="${RST}"

L2="${PC}${PCT}%${RST} ${BAR} ${DAN}${IN_FMT}/${OUT_FMT}${RST} ${S} ${DAN}${COST_FMT}${RST} ${S} ${DAN}${DUR}${RST}"

echo -e "$L1"
echo -e "$L2"
