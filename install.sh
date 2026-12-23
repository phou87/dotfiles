#!/usr/bin/env bash
# Symlink the dotfiles into $HOME. Existing files are renamed, never deleted.
# Safe to run again.
set -euo pipefail

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
stamp=$(date +%Y%m%d%H%M%S)

for file in .shellrc .bash_profile .bashrc .zshrc .gitconfig; do
  source="$repo/$file"
  target="$HOME/$file"

  if [[ -L "$target" && "$(readlink "$target")" == "$source" ]]; then
    echo "ok      $target"
    continue
  fi

  if [[ -e "$target" || -L "$target" ]]; then
    mv "$target" "$target.backup.$stamp"
    echo "backup  $target.backup.$stamp"
  fi

  ln -s "$source" "$target"
  echo "link    $target"
done
