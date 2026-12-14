# Dotfiles

Bare-repo setup for macOS (zsh, git, ssh). Forked from [Alex Tercete's
dotfiles](https://github.com/alextercete/dotfiles); trimmed to what this machine
still uses.

## Install

```shell
git clone --bare git@github.com:stanislavhamara/dotfiles.git ~/.dotfiles
git --git-dir=$HOME/.dotfiles --work-tree=$HOME checkout
git --git-dir=$HOME/.dotfiles --work-tree=$HOME config --local status.showUntrackedFiles no
```

Install [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh) if needed, then
`chsh -s $(which zsh)` and restart the terminal.

## Git identity

```shell
git config --file ~/.gitconfig.user user.name "<name>"
git config --file ~/.gitconfig.user user.email "<email>"
git config --file ~/.gitconfig.user user.signingkey "<ssh-signing-key>"
```

Commits are signed with SSH via 1Password (`gpg.format = ssh`). Keep
`~/.config/git/allowed_signers` and the 1Password SSH agent configured locally.

## Day-to-day

```shell
alias dotfiles="git --git-dir=$HOME/.dotfiles --work-tree=$HOME"
dotfiles status
dotfiles add -u
dotfiles commit
dotfiles push
```

Machine-local bits (1Password `SSH_AUTH_SOCK`, DR host keys, etc.) stay
untracked — do not commit them to this public repo.
