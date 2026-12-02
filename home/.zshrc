source ~/.config/zsh/zshrc
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"

# Added by Antigravity IDE
export PATH="/Users/pavitarrana/.antigravity-ide/antigravity-ide/bin:$PATH"
export PATH=$PATH:$HOME/go/bin
. "$HOME/.cargo/env"

alias vi='nvim'
alias vim='nvim'
eval "$(fzf --zsh)"

# pnpm
export PNPM_HOME="/Users/pavitarrana/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Hermes Agent command
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
