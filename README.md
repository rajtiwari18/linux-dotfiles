# Shell Dotfiles

Personal shell configuration for bash and zsh.

## Structure

```
.
├── .zshrc              # Zsh configuration
├── .bashrc             # Bash configuration
├── shell/
│   └── config/
│       ├── aliases     # Shared shell aliases
│       └── functions   # Shared shell functions
├── install.sh          # Symlink installer
└── README.md
```

## Install

```bash
./install.sh
```

Existing configs are backed up (`.bak`) before symlinking.

## What's included

- History settings (large history, dedup, sharing)
- Editor defaults (nvim)
- Git aliases (`gs`, `ga`, `gc`, `gp`, `gl`, etc.)
- Utility functions (`extract`, `ff`, `mkcd`, `killport`, etc.)
- Git branch in prompt
- Completion improvements (zsh)
