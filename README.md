# dotfiles

Personal dotfiles for use with [Ona](https://ona.com/docs/ona/configuration/dotfiles/overview).

## What's included

- `zshrc` - Zsh configuration with oh-my-zsh, custom aliases, and prompt
- `install.sh` - Non-interactive install script (runs automatically on Ona environment creation)

## Setup

Link this repo as your dotfiles in Ona. On new environment creation, Ona clones this repo to `~/dotfiles` and runs `install.sh`.

## Secrets

API keys and secrets are **not** stored here. Use Ona's secrets feature or add them to `~/.zshrc.local` (sourced automatically, not tracked by git).
