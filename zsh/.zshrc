export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="ryan"

zstyle ':omz:update' mode auto

COMPLETION_WAITING_DOTS="true"

plugins=(git fzf)

source $ZSH/oh-my-zsh.sh

export EDITOR="nvim"


export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
eval "$(/opt/homebrew/bin/brew shellenv)"


# bun completions
[ -s "/Users/ryanhuang/.bun/_bun" ] && source "/Users/ryanhuang/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

. "$HOME/.local/bin/env"
