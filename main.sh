#!/bin/bash
####################################################
# Script name : brew_dump.sh
# Description : Automatically back up the Brewfile.
# Date        : 2021-09-02
# @copyright  2021 Bell's market <bellsmarketweb+github@gmail.com>
# @see        https://github.com/bellsmarket
####################################################

set -euo pipefail

DOTFILES_DIR="$HOME/dotfiles/homebrew"

function pushBrewFile() {
  cd "$DOTFILES_DIR"
  git pull
  git add "$file"
  git commit -m "update $file ($(date '+%Y-%m-%d %H:%M:%S'))"
  git push
}

function downloadBrewDumpFile() {
  local dest="$DOTFILES_DIR/$file"
  rm -f "$dest"
  brew bundle dump --file "$dest"
}

function main() {
  if [ "$(uname -m)" = "x86_64" ]; then
    file="Brewfile-pro"
  else
    file="Brewfile-air"
  fi
  downloadBrewDumpFile
  pushBrewFile
}

main "$@"
