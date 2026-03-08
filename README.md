# InkWash Terminal Theme

A terminal theme inspired by Chinese ink wash painting. Light background, dark text, generous whitespace.

```
纸  #d2c9c0  ██████  Background — aged rice paper
浓墨 #2a2520  ██████  Bold text — full ink
重墨 #504b44  ██████  Default text — medium ink
淡墨 #9a9590  ██████  Suggestions — light ink
清墨 #d0cbc3  ██████  Separators — fading wash
朱印 #ff006e  ██████  Errors — vermillion seal
```

## Design

- **Paper as background, ink as text** — like writing on rice paper
- **Bold = full ink, regular = diluted ink** — controls the black/white ratio
- **40px margins, line spacing 7** — scroll painting mounting whitespace
- **Low saturation ANSI colors** — moss green, indigo, ochre, plum, celadon
- **One accent: #ff006e** — the vermillion seal stamp on a painting

## What's included

| File | Description |
|------|-------------|
| `konsole/InkWash.colorscheme` | Konsole color scheme (aged paper) |
| `konsole/InkWash.profile` | Konsole profile (font, spacing, margins) |
| `konsole/Minimal.colorscheme` | Alternate bright paper variant |
| `konsole/Minimal.profile` | Alternate bright paper profile |
| `zsh/.p10k.zsh` | Powerlevel10k prompt config |
| `zsh/syntax-theme.zsh` | ZSH syntax highlighting + autosuggestion colors |
| `claude-code/statusline.sh` | Claude Code bottom status bar |

## Requirements

- Konsole (KDE terminal)
- ZSH + Oh My Zsh + Powerlevel10k
- JetBrainsMono Nerd Font
- `jq` (for Claude Code statusline)

## Install

```bash
git clone https://github.com/dkjsiogu/inkwash-terminal.git
cd inkwash-terminal
chmod +x install.sh
./install.sh
```

Then restart your terminal. In Konsole, select the **InkWash** profile.

## Claude Code statusline

Add to `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "~/.claude/statusline.sh",
    "padding": 0
  }
}
```

## License

MIT
