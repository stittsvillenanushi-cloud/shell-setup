#!/bin/bash
set -e
cd "$(dirname "$0")"
for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do if [ -x "$b" ]; then eval "$("$b" shellenv)"; break; fi; done
brew install starship zsh-autosuggestions zsh-syntax-highlighting
brew install --cask font-jetbrains-mono-nerd-font
[ -d /Applications/iTerm.app ] || brew install --cask iterm2
mkdir -p ~/.config/shell-setup
stamp=$(date +%s)
if [ -f ~/.config/starship.toml ]; then cp ~/.config/starship.toml ~/.config/starship.toml.bak-$stamp; fi
cp starship.toml ~/.config/starship.toml
cp zshrc ~/.config/shell-setup/zshrc

# Never replace ~/.zshrc: add one line that loads the shared settings.
line='source ~/.config/shell-setup/zshrc'
if ! grep -qxF "$line" ~/.zshrc 2>/dev/null; then
  if [ -f ~/.zshrc ]; then cp ~/.zshrc ~/.zshrc.bak-$stamp; fi
  printf '\n%s\n' "$line" >> ~/.zshrc
fi
echo "Done. Open iTerm2."
