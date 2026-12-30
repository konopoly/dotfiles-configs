# dotfiles-configs
My personal configuration and dot files

## Setup

```sh
git clone git@github.com:konopoly/dotfiles-configs.git ~/Git/dotfiles-configs
~/Git/dotfiles-configs/install.sh
```

The script links the configs, backs up anything already there, installs
Oh My Zsh, and lists any missing tools: Neovim, Node, ripgrep, fzf, herdr.

Neovim must be 0.11.x; the pinned plugins don't work on 0.13.
Run `:Lazy restore` for the pinned plugin versions and `:MasonInstall prettier`
for formatting. Language servers install on their own.
