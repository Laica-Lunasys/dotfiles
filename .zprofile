# WSL Support
if [ ! -z $WSL_DISTRO_NAME ]; then
    export PATH="$PATH:$HOME/dotfiles/tools/wsl-utils/bin"
fi

# Load local
[[ ! -f ~/.zprofile.local.zsh ]] || source ~/.zprofile.local.zsh
