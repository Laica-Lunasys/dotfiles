is_human || return 0

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

## Autoload
autoload -Uz colors && colors
autoload -Uz vcs_info
autoload -Uz add-zsh-hook
autoload -Uz compinit && compinit -C

# Avoid duplicates in path
typeset -U path PATH

#---------------------
# Appearance
#---------------------
# LS_COLOR
source $HOME/.zsh/color.zsh

# Prompt (fallback)
# PS1="[%n@%m %~]%# "

#-------------------------------
# For multiline prompt support
#-------------------------------
# clear command for non-ncurses environment
# function clear() {
#     if (( $+commands[clear] )) && command clear 2>/dev/null; then
#         return
#     fi
#     echoti clear 2>/dev/null
#     print -n -- "\e[H\e[2J\e[3J"
# }
#
# function __run_print_next_time() {
#     if [ "${__do_not_print_next_time}" = "YES" ]; then
#         unset __do_not_print_next_time
#     else
#         print
#     fi
# }

# Draw newline before every prompt rendering
# + Don't print newline at first prompt rendering
# (function activation only)
# __do_not_print_next_time="YES"
# add-zsh-hook precmd __run_print_next_time

# clear console buffers
# + Don't print newline in next prompt rendering
# alias clear="__do_not_print_next_time='YES' && clear"

#----------------------
# Keybind
#----------------------
bindkey -e
source $HOME/.zsh/keybinds.zsh

#----------------
# Completion
#----------------
# Option
setopt auto_param_slash
setopt mark_dirs
setopt list_types
setopt auto_menu
setopt auto_param_keys
setopt interactive_comments
setopt magic_equal_subst
setopt share_history

setopt complete_in_word
setopt always_last_prompt

setopt nonomatch

setopt hist_ignore_space

zstyle ':completion:*' completer _expand _complete _match _prefix _approximate _list _history
zstyle ':completion:*' verbose yes
zstyle ':completion:*:default' menu select=2
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:options' description 'yes'

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' group-name ''
zstyle ':completion:*' use-cache true

# zstyle ':completion:*:cd:*' ignore-parents parent pwd

#-----------------------
# Misc Settings
#-----------------------
# History
HISTFILE=$HOME/.zsh_history
HISTSIZE=1000000
SAVEHIST=1000000

#---------------------
# Import settings
#---------------------
case "$OSTYPE" in
    linux*) OS=linux ;;
    darwin*) OS=macos ;;
esac
PROFILE_DIR="$HOME/.zsh/profile/$OS.zsh"
if [ -e $PROFILE_DIR ]; then
    source $PROFILE_DIR
fi
source $HOME/.zsh/util.zsh
source $HOME/.zsh/omz/title.zsh
source $HOME/.zsh/omz/directory.zsh

if [ ! -z $WSL_DISTRO_NAME ]; then
    source $HOME/.zsh/wsl.zsh
fi

export PATH="$PATH:$HOME/.local/share/mise/shims:$HOME/.local/bin"

# fzf: Optimize completion
if (( $+commands[fzf] )); then
    source <(fzf --zsh)
fi

# Experimental (do not enable)
# source $HOME/.zsh/plugins/cmd-hook.zsh

eval "$(sheldon source)"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh && source ~/.zsh/p10k.zsh

# Load local
[[ ! -f ~/.zshrc.local.zsh ]] || source ~/.zshrc.local.zsh
