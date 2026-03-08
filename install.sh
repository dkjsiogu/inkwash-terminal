#!/bin/bash
# InkWash Terminal Theme - install script

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Installing InkWash Terminal Theme..."
echo ""

# Konsole
if [ -d "$HOME/.local/share/konsole" ]; then
  cp "$SCRIPT_DIR/konsole/InkWash.colorscheme" "$HOME/.local/share/konsole/"
  cp "$SCRIPT_DIR/konsole/InkWash.profile" "$HOME/.local/share/konsole/"
  cp "$SCRIPT_DIR/konsole/Minimal.colorscheme" "$HOME/.local/share/konsole/"
  cp "$SCRIPT_DIR/konsole/Minimal.profile" "$HOME/.local/share/konsole/"
  echo "[ok] Konsole color scheme + profile installed"
else
  echo "[skip] Konsole not found"
fi

# p10k
if [ -f "$HOME/.p10k.zsh" ]; then
  cp "$HOME/.p10k.zsh" "$HOME/.p10k.zsh.bak"
  echo "[ok] Backed up existing .p10k.zsh"
fi
cp "$SCRIPT_DIR/zsh/.p10k.zsh" "$HOME/.p10k.zsh"
echo "[ok] p10k config installed"

# Syntax theme
if [ -f "$HOME/.zshrc" ]; then
  if grep -q '# ── 水墨' "$HOME/.zshrc"; then
    echo "[skip] Syntax theme already in .zshrc"
  else
    echo "" >> "$HOME/.zshrc"
    cat "$SCRIPT_DIR/zsh/syntax-theme.zsh" >> "$HOME/.zshrc"
    echo "[ok] Syntax theme appended to .zshrc"
  fi
fi

# Claude Code statusline
if [ -d "$HOME/.claude" ]; then
  cp "$SCRIPT_DIR/claude-code/statusline.sh" "$HOME/.claude/statusline.sh"
  chmod +x "$HOME/.claude/statusline.sh"
  echo "[ok] Claude Code statusline installed"

  if [ -f "$HOME/.claude/settings.json" ]; then
    if grep -q 'statusLine' "$HOME/.claude/settings.json"; then
      echo "[skip] statusLine already configured in settings.json"
    else
      echo "[info] Add this to ~/.claude/settings.json:"
      echo '  "statusLine": { "type": "command", "command": "~/.claude/statusline.sh", "padding": 0 }'
    fi
  fi
else
  echo "[skip] Claude Code not found"
fi

echo ""
echo "Done. Restart your terminal to see the theme."
