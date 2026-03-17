# Terminal Themes

两套终端主题，同一套工具链 (Konsole + ZSH + p10k + Claude Code)。

## 水墨 InkWash

白纸黑字，大量留白。中国水墨画风格。

```
纸  #d2c9c0  ██████  旧宣纸
浓墨 #2a2520  ██████  饱满墨色
重墨 #504b44  ██████  蘸水稀释
淡墨 #9a9590  ██████  淡淡一笔
朱印 #ff006e  ██████  落款朱砂
```

- 浅底深字，粗体浓墨常规重墨
- 边距 40px 行距 7，卷轴装裱留白
- 低饱和 ANSI 色: 苔绿、靛蓝、藤黄、青瓷
- 文件在 `konsole/` `zsh/` `claude-code/`

## 棱镜 Prism

纯黑底满饱和色，极致对比极致色差。白光穿过棱镜。

```
黑  #050508  ██████  纯黑深空
白  #f0f0f0  ██████  纯白光
红  #ff0044  ██████  错误/冲突
绿  #00ff77  ██████  Git/成功
黄  #ffd000  ██████  字符串/费用
蓝  #0077ff  ██████  重定向/链接
紫  #dd00ff  ██████  关键字/通配
青  #00ddff  ██████  目录/路径
```

- 纯黑底 + 满饱和 6 色, 色相间隔最大化
- 每种颜色在色轮上均匀分布, 互不相近
- Git: 绿=clean 黄=modified 紫=untracked 红=conflict
- 文件在 `prism/`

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
./install.sh        # 安装水墨主题
```

Prism 主题手动安装:

```bash
# Konsole
cp prism/Prism.colorscheme prism/Prism.profile ~/.local/share/konsole/

# p10k
cp prism/.p10k.zsh ~/.p10k.zsh

# Claude Code statusline
cp prism/statusline.sh ~/.claude/statusline.sh

# 语法高亮 — 追加到 .zshrc 末尾
cat prism/syntax-theme.zsh >> ~/.zshrc
```

重启终端，在 Konsole 中选择对应 Profile 即可。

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
