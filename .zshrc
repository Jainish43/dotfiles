export ZSH=~/.oh-my-zsh

ZSH_THEME="robbyrussell"    # custom_robbyrussell

plugins=(pyenv git zsh-autosuggestions zsh-syntax-highlighting tmux aws kube-ps1)

source $ZSH/oh-my-zsh.sh

alias py=python3
alias python=python3
alias pip=pip3

bindkey -s ^f "tmux-sessionizer\n"

export PATH="$HOME/.local/scripts/:$PATH"
export PATH="$HOME/.local/bin/:$PATH"
export PATH="$HOME/go/bin/:$PATH"

autoload -U +X bashcompinit && bashcompinit

export N_PREFIX="$HOME/.n"
export PATH="$N_PREFIX/bin:$PATH"

. "$HOME/.local/bin/env"


export PATH=$PATH:$HOME/.cargo/bin
export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"

export LDFLAGS="-L/opt/homebrew/opt/postgresql@18/lib"
export CPPFLAGS="-I/opt/homebrew/opt/postgresql@18/include"

source <(fzf --zsh)
export PATH="$HOME/.moon/bin:$PATH"

export SSL_CERT_FILE=~/zscaler-ca.pem

# pnpm
export PNPM_HOME="/Users/L117762/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Cortex tools
export PATH="$HOME/.cortex:$PATH"

export SSL_CERT_FILE=/opt/homebrew/etc/openssl@3/cert.pem
export REQUESTS_CA_BUNDLE=/opt/homebrew/etc/openssl@3/cert.pem
export CURL_CA_BUNDLE=/opt/homebrew/etc/openssl@3/cert.pem

# Machine-local secrets (e.g. UV_INDEX_LILLY_PYTHON_USERNAME/PASSWORD) live in
# ~/.zshrc.local, which is NOT tracked in this repo.
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
export CODEX_PROFILE="lilly-code"


# >>> Magnitude CLI PATH >>>
case "$PATH" in
  "$HOME/.magnitude/bin"|"$HOME/.magnitude/bin":*) ;;
  *) export PATH="$HOME/.magnitude/bin:$PATH" ;;
esac
# <<< Magnitude CLI PATH <<<
#

export DOCKER_HOST=unix:///Users/L117762/.local/share/containers/podman/machine/podman.sock

# logcli (Grafana Loki v4.0.0-rc.6)
eval "$(logcli --completion-script-zsh)"
