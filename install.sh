#!/bin/bash
set -e
cd "$(dirname "$0")"
for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do if [ -x "$b" ]; then eval "$("$b" shellenv)"; break; fi; done
brew install starship zsh-autosuggestions zsh-syntax-highlighting
brew install --cask font-jetbrains-mono-nerd-font
[ -d /Applications/iTerm.app ] || brew install --cask iterm2
mkdir -p ~/.config
for f in ~/.zshrc ~/.config/starship.toml; do
  if [ -f "$f" ]; then cp "$f" "$f.bak-$(date +%s)"; fi
done
cp zshrc ~/.zshrc
cp starship.toml ~/.config/starship.toml
echo "Done. Open iTerm2."
