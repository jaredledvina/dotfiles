export LANG='en_US.UTF-8'
export LC_ALL='en_US.UTF-8'
export VISUAL='vim'
export EDITOR="$VISUAL"

# Prepend our dirs to the inherited PATH; -U drops later duplicates
typeset -U path
export PATH  # zsh does not export a PATH it made up itself
path=(
  $HOME/.bin
  /opt/homebrew/{bin,sbin}
  /usr/local/{bin,sbin}
  $path
  /usr/{bin,sbin} /{bin,sbin}
  ${GOPATH:-$HOME/go}/bin  # go install target (Go default GOPATH)
)

# Homebrew completions; must be on fpath before prezto runs compinit
if [[ -d /opt/homebrew/share/zsh/site-functions ]]; then
  fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
fi

# From prezto: https://github.com/sorin-ionescu/prezto/blob/master/runcoms/zshenv
# Ensure that a non-login, non-interactive shell has a defined environment.
if [[ ( "$SHLVL" -eq 1 && ! -o LOGIN ) && -s "${ZDOTDIR:-$HOME}/.zprofile" ]]; then
  source "${ZDOTDIR:-$HOME}/.zprofile"
fi
