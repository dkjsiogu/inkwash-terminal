# ── 水墨 ──────────────────────────────────────────────────────────
# 宣纸为底, 墨书为字, 留白为魂, 朱印点睛

# 建议补全: 淡墨, 可辨但不争
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#9a9590'

# 语法: 墨分浓淡
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[default]='fg=#2a2520'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#ff006e'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#2a2520,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#2a2520,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#2a2520,bold'
ZSH_HIGHLIGHT_STYLES[function]='fg=#2a2520,bold'
ZSH_HIGHLIGHT_STYLES[command]='fg=#2a2520,bold'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#2a2520,bold'
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#8a867e'
ZSH_HIGHLIGHT_STYLES[path]='fg=#2a2520,underline'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#6a6560'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#6a6560'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#6a6560'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#6a6560'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#6a6560'
ZSH_HIGHLIGHT_STYLES[assign]='fg=#2a2520'
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#8a867e'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#b2aea6'
ZSH_HIGHLIGHT_STYLES[arg0]='fg=#2a2520,bold'

# ls: 墨色层次
export LS_COLORS='di=1:ln=0:so=0:pi=0:ex=1:bd=0:cd=0:su=0:sg=0:tw=0:ow=0'
