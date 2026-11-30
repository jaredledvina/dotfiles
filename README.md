# dotfiles
My personal dotfiles repo 

## Prerequisites
0. Install [Homebrew](https://brew.sh) and the 1Password app
1. In 1Password, enable Settings > Developer > "Use the SSH agent"; the
   GitHub SSH key (`.ssh/1password.pub`) lives in 1Password

## Setup
0. `cd $HOME`
1. `git clone https://github.com/akerl/....git`
2. `mkdir Projects && cd Projects`
3. `git clone git@github.com:jaredledvina/dotfiles.git`
4. `brew bundle --file ~/Projects/dotfiles/Brewfile`
5. On macOS with 1Password, create `~/.ssh/config.d/1password` (see below)
6. `~/.../bin/... conf ~/Projects/dotfiles/.dotdotdot.conf`
7. `~/.../bin/... update`
8. `~/.../bin/... install`
9. `exit`
10. Open a new session and enjoy

## Updating
0. Edit, add, and push change
1. `dot super_update_install`
2. Open a new session and enjoy

### Local macOS 1Password SSH agent setup:

Do this before `install`, which replaces `~/.ssh/config`. `IdentitiesOnly` is
on, so `~/.ssh/1password.pub` (tracked) tells ssh which agent key to offer.

```
❯ cat ~/.ssh/config.d/1password
Host *
  IdentityAgent "~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
```

### Local macOS 1Password Gitconfig setup:

```
❯ cat ~/.gitconfig.d/local
[user]
  signingkey = ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAAIQff+o6cS70+bpt8f2wrqmTKqojIeBEjXnL8XfJOb

[gpg]
  format = ssh

[gpg "ssh"]
  program = "/Applications/1Password.app/Contents/MacOS/op-ssh-sign"

[commit]
  gpgsign = true
```
