# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

bindkey -v
bindkey -M viins 'jj' vi-cmd-mode
bindkey -M viins '^J' history-search-forward
bindkey -M viins '^K' history-search-backward
bindkey -M viins '^L' vi-forward-char
bindkey -M viins '^H' vi-backward-char

# export PROMPT='
# %F{blue}%~%f
# %F{magenta}⏵%f '

eval "$(sheldon source)"

# To customize prompt, run `p10k configure` or edit ~/.config/zsh/.p10k.zsh.
[[ ! -f ~/.config/zsh/.p10k.zsh ]] || source ~/.config/zsh/.p10k.zsh
