alias ls='ls --color=auto'
alias ll='ls -la'
alias up='"${DOTFILES_DIR:-$HOME/dotfiles}/up.sh"'

# Neovide: `v` starts it on every OS
if [[ "$OSTYPE" == darwin* ]]; then
    alias neovide='/Applications/Neovide.app/Contents/MacOS/neovide --fork'
    alias v='neovide'
elif [[ -n "${WSL_DISTRO_NAME:-}" ]]; then
    alias neovide="'/mnt/c/Program Files/Neovide/Neovide.exe' --wsl"
    alias v='neovide'
fi
