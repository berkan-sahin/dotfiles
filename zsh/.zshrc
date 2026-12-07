# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

autoload -U colors && colors

[[ -f ~/.p10k.zsh ]] || PS1="%B%{$fg[red]%}[%{$fg[yellow]%}%n%{$fg[green]%}@%{$fg[blue]%}%M %{$fg[magenta]%}%~%{$fg[red]%}]%{$reset_color%}$%b "

# The following lines were added by compinstall

zstyle ':completion:*' completer _complete _ignored
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list '' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}'
zstyle ':completion:*' menu select=0
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle :compinstall filename '/home/bsahin/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall
# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
setopt autocd
bindkey -e
# End of lines configured by zsh-newuser-install

export DENO_INSTALL="/home/bsahin/.deno"
#export GEM_HOME="$(gem env user_gemhome)"
export EDITOR=$(which nvim)
which podman 2>/dev/null >/dev/null && export DOCKER_HOST=unix:///run/user/$UID/podman/podman.sock
export PATH=/usr/local/cuda/bin:$PATH:$DENO_INSTALL/bin:/usr/local/texlive/2023/bin/x86_64-linux:/home/bsahin/.emacs.d/bin:/home/bsahin/.config/emacs/bin:/home/bsahin/.local/bin:/home/bsahin/.local/share/gem/ruby/3.0.0/bin:/home/bsahin/bin:/home/bsahin/.local/bin/statusbar
export LD_LIBRARY_PATH=/usr/local/cuda/lib:$PATH
export QT_QPA_PLATFORM=xcb
[[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
[[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
[[ -f ~/Documents/src/powerlevel10k/powerlevel10k.zsh-theme ]] && source ~/Documents/src/powerlevel10k/powerlevel10k.zsh-theme
[[ -f /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme ]] && source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme
[[ -f /run/current-system/sw/share/zsh-powerlevel10k/powerlevel10k.zsh-theme ]] && source /run/current-system/sw/share/zsh-powerlevel10k/powerlevel10k.zsh-theme

[[ -f /run/current-system/sw/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && source /run/current-system/sw/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -f /run/current-system/sw/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && source /run/current-system/sw/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
DISABLE_AUTO_TITLE="true"


# Add the following lines to set the terminal title
function set_terminal_title() {
  local user_host_dir="%n@%m: %~"
  print -Pn "\e]0;${user_host_dir}\a"
}

# Use the precmd hook to update the terminal title before each command prompt
precmd_functions+=(set_terminal_title)


# Aliases
alias ls="ls --color=auto"
alias grep="grep --color=auto"
[[ -x /usr/bin/nvim ]] && alias vim="nvim"
[[ -x /usr/bin/nvim ]] && alias vi="nvim"
which nvim 2>/dev/null >/dev/null && alias vi="nvim"
which nvim 2>/dev/null >/dev/null && alias vim="nvim"
alias ll="ls --color=auto -lAh"
#[[ -x /usr/bin/exa ]] && alias ls="exa" && alias ll="exa -lah --git" && alias tree="exa -l --tree --git"
#[[ -x /usr/bin/eza ]] && alias ls="eza" && alias ll="eza -lah --git" && alias tree="eza -l --tree --git"
which eza 2>/dev/null >/dev/null && alias ls="eza" && alias ll="eza -lah --git" && alias tree="eza -l --tree --git"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# To customize prompt, run `p10k configure` or edit ~/dotfiles/p10k/.p10k.zsh.
[[ ! -f ~/dotfiles/p10k/.p10k.zsh ]] || source ~/dotfiles/p10k/.p10k.zsh

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/bsahin/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/bsahin/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/home/bsahin/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/home/bsahin/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<


# Add RVM to PATH for scripting. Make sure this is the last PATH variable change.
export PATH="$HOME/.rvm/bin:$PATH"
export PATH="/home/bsahin/.pixi/bin:$PATH"
# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/bsahin/.lmstudio/bin"
# End of LM Studio CLI section
