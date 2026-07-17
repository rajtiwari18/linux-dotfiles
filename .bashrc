# ── History ──────────────────────────────────────────────────────
HISTFILE=~/.bash_history
HISTSIZE=50000
SAVEHIST=50000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend

# ── Options ──────────────────────────────────────────────────────
shopt -s checkwinsize
shopt -s cdspell
shopt -s globstar
shopt -s hostcomplete
shopt -s nocaseglob

# ── Exports ──────────────────────────────────────────────────────
export EDITOR='nvim'
export VISUAL='nvim'
export PAGER='less'
export LESS='-R -F -X'
export LANG='en_US.UTF-8'
export LC_ALL='en_US.UTF-8'

# ── Path ─────────────────────────────────────────────────────────
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$HOME/go/bin:$PATH"

# ── Prompt ───────────────────────────────────────────────────────
parse_git_branch() {
    git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ (\1)/'
}
PS1='\[\033[01;36m\]\w\[\033[00m\] \[\033[01;33m\]$(parse_git_branch)\[\033[00m\]\n\[\033[01;32m\]\$\[\033[00m\] '

# ── Source configs ───────────────────────────────────────────────
[ -f "$HOME/.config/shell/aliases" ] && source "$HOME/.config/shell/aliases"
[ -f "$HOME/.config/shell/functions" ] && source "$HOME/.config/shell/functions"
