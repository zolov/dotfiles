#!/usr/bin/env bash
set -euo pipefail

dotfiles_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v git >/dev/null 2>&1; then
  printf 'git is required to initialize the dotfiles submodules.\n' >&2
  exit 1
fi

if ! command -v stow >/dev/null 2>&1; then
  printf 'GNU Stow is required. Install it, then run setup.sh again.\n' >&2
  exit 1
fi

git -C "$dotfiles_dir" submodule update --init --recursive

cd "$dotfiles_dir"
stow --target="$HOME" --restow */
