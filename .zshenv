export LANG='en_US.UTF-8'
export LC_ALL='en_US.UTF-8'
export GOPATH=$HOME/Projects

function _build_path() {
    local LOCAL_PATHS='/usr/local/sbin:/usr/local/bin'
    local SBIN_PATHS='/usr/sbin:/sbin'
    local BIN_PATHS='/usr/bin:/bin'
    local ALL_BIN_PATHS="$SBIN_PATHS:$BIN_PATHS"
    local BREW_PATHS='/opt/homebrew/bin:/opt/homebrew/sbin'
    local GO_PATHS="$GOPATH/bin"
    PATH="$HOME/.bin:$BREW_PATHS:$LOCAL_PATHS:$ALL_BIN_PATHS:$GO_PATHS"
    export PATH
}

_build_path

# Homebrew completions; must be on fpath before prezto runs compinit
if [[ -d /opt/homebrew/share/zsh/site-functions ]]; then
  fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
fi

# From prezto: https://github.com/sorin-ionescu/prezto/blob/master/runcoms/zshenv
# Ensure that a non-login, non-interactive shell has a defined environment.
if [[ ( "$SHLVL" -eq 1 && ! -o LOGIN ) && -s "${ZDOTDIR:-$HOME}/.zprofile" ]]; then
  source "${ZDOTDIR:-$HOME}/.zprofile"
fi
