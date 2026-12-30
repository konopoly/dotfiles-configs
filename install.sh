#!/usr/bin/env bash
# Links these dotfiles into place. Safe to re-run.
# Anything already in the way is renamed to <file>.backup-<timestamp>.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
stamp="$(date +%Y%m%d-%H%M%S)"

link() {
  local src="$repo/$1" dest="$2"
  if [ "$(readlink "$dest" || true)" = "$src" ]; then
    echo "ok      $dest"
    return
  fi
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mv "$dest" "$dest.backup-$stamp"
    echo "backup  $dest.backup-$stamp"
  fi
  ln -s "$src" "$dest"
  echo "linked  $dest"
}

link .zshrc            "$HOME/.zshrc"
link .prettierrc       "$HOME/.prettierrc"
link nvim              "$HOME/.config/nvim"
link herdr/config.toml "$HOME/.config/herdr/config.toml"

if [ ! -d "$HOME/.oh-my-zsh" ]; then
  git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi

export PATH="$HOME/.local/bin:$PATH"
for tool in nvim node rg fzf herdr; do
  command -v "$tool" > /dev/null || echo "missing $tool (install it yourself)"
done
