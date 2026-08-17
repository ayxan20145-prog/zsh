# Powerlevel10k instant prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi


# Environment
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="/usr/local/bin:$PATH"


# History
HISTFILE="$HOME/.zsh/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt appendhistory
setopt sharehistory
setopt hist_ignore_dups
setopt hist_ignore_all_dups
setopt hist_save_no_dups


# Options
setopt autocd
setopt interactivecomments


# Aliases
alias ls="eza -lah --git --group-directories-first --icons"
alias tree="eza --tree --level=3 -a --icons"
alias fastfetch='fastfetch -c examples/13'


# Powerlevel10k
source ~/.zsh/powerlevel10k/powerlevel10k.zsh-theme

[[ ! -f ~/.zsh/.p10k.zsh ]] || source ~/.zsh/.p10k.zsh
