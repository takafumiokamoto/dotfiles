[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

if command -v mise >/dev/null 2>&1; then
    eval "$(mise activate zsh --shims)"
fi
export PATH="~/.local/bin:$PATH"
