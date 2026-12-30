typeset -U path  # no duplicate PATH entries
path=("$HOME/.local/bin" $path)

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="minimal"

plugins=(git)

source $ZSH/oh-my-zsh.sh

export CLICOLOR=1
export EDITOR='nvim'
export VISUAL='nvim'

alias vi='nvim'
alias vim='nvim'

# fzf: Ctrl+R history, Ctrl+T files, Alt+C cd
if command -v fzf &> /dev/null; then
  source <(fzf --zsh)
fi
