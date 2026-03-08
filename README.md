# 水墨终端 InkWash Terminal

中国水墨画风格终端主题。白纸黑字，大量留白。

```
纸  #d2c9c0  ██████  背景 — 旧宣纸
浓墨 #2a2520  ██████  粗体 — 饱满墨色
重墨 #504b44  ██████  正文 — 蘸水稀释
淡墨 #9a9590  ██████  补全建议 — 淡淡一笔
清墨 #d0cbc3  ██████  分隔线 — 水痕将干
朱印 #ff006e  ██████  错误 — 落款朱砂
```

## 设计理念

- **宣纸为底，墨书为字** — 浅底深字，如同在纸上书写
- **粗体浓墨，常规重墨** — 用笔墨浓淡控制黑白比例，长时间使用不刺眼
- **边距 40px，行距 7** — 如同卷轴画的装裱留白
- **低饱和 ANSI 色** — 苔绿、靛蓝、藤黄、紫檀、青瓷，像国画颜料兑了墨水
- **唯一强调色 #ff006e** — 画作落款处的一方朱印

## 包含文件

| 文件 | 说明 |
|------|------|
| `konsole/InkWash.colorscheme` | Konsole 配色方案 (旧宣纸) |
| `konsole/InkWash.profile` | Konsole 配置 (字体/行距/边距) |
| `konsole/Minimal.colorscheme` | 亮纸变体 |
| `konsole/Minimal.profile` | 亮纸变体配置 |
| `zsh/.p10k.zsh` | Powerlevel10k 提示符配置 |
| `zsh/syntax-theme.zsh` | ZSH 语法高亮 + 自动补全配色 |
| `claude-code/statusline.sh` | Claude Code 底部状态栏 |

## 依赖

- Konsole (KDE 终端)
- ZSH + Oh My Zsh + Powerlevel10k
- JetBrainsMono Nerd Font
- `jq` (Claude Code 状态栏需要)

## 安装

```bash
git clone https://github.com/dkjsiogu/inkwash-terminal.git
cd inkwash-terminal
chmod +x install.sh
./install.sh
```

重启终端，在 Konsole 中选择 **InkWash** 配置即可。

## Claude Code 状态栏

在 `~/.claude/settings.json` 中添加：

```json
{
  "statusLine": {
    "type": "command",
    "command": "~/.claude/statusline.sh",
    "padding": 0
  }
}
```

## 许可

MIT
