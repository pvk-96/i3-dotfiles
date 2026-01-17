# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# -------------------------------------------------
# Oh My Zsh base
# -------------------------------------------------

export ZSH="$HOME/.oh-my-zsh"

# Theme (ONLY ONCE)
ZSH_THEME="powerlevel10k/powerlevel10k"

# -------------------------------------------------
# Plugins
# -------------------------------------------------

plugins=(
  git
  zsh-autosuggestions
  zsh-history-substring-search
  zsh-syntax-highlighting
)

# Load Oh My Zsh
source $ZSH/oh-my-zsh.sh

# -------------------------------------------------
# History behavior (recommended)
# -------------------------------------------------

setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
#setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY

# -------------------------------------------------
# History substring search (DEFINITIVE FIX)
# Must be AFTER Oh My Zsh
# -------------------------------------------------

autoload -Uz history-substring-search-up
autoload -Uz history-substring-search-down

zle -N history-substring-search-up
zle -N history-substring-search-down

bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# -------------------------------------------------
# Quality of life
# -------------------------------------------------

setopt NO_BEEP

# -------------------------------------------------
# Aliases (optional examples)
# -------------------------------------------------

alias ll='ls -lah'
alias gs='git status'
alias reloadi3='i3-msg reload'
alias restarti3='i3-msg restart'

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# -------------------------------------------------
# fzf integration (Mint / Ubuntu compatible)
# -------------------------------------------------

if [ -f /usr/share/doc/fzf/examples/key-bindings.zsh ]; then
  source /usr/share/doc/fzf/examples/key-bindings.zsh
fi

if [ -f /usr/share/doc/fzf/examples/completion.zsh ]; then
  source /usr/share/doc/fzf/examples/completion.zsh
fi

# Nerdy animated welcome banner
if [[ -f ~/.config/zsh/welcome.sh && -z "$WELCOME_SHOWN" ]]; then
  export WELCOME_SHOWN=1
  ~/.config/zsh/welcome.sh
fi

