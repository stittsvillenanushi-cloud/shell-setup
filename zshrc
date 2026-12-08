if ! command -v brew >/dev/null; then if [[ -x /opt/homebrew/bin/brew ]]; then eval "$(/opt/homebrew/bin/brew shellenv)"; else eval "$(/usr/local/bin/brew shellenv)"; fi; fi
export PATH="$HOME/.local/bin:$PATH"


# prompt and autocomplete
FPATH="$(brew --prefix)/share/zsh/site-functions:$FPATH"
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
HISTFILE=~/.zsh_history HISTSIZE=10000 SAVEHIST=10000
setopt SHARE_HISTORY
eval "$(starship init zsh)"
source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"  # keep last
# random background per iTerm window/tab
if [[ -o interactive && $TERM_PROGRAM == iTerm.app ]]; then
  themes=(            # background:text
    1e1e2e:ffe08a     # navy   : yellow
    0f2a1d:ffd1e3     # green  : pink
    2a1020:b8ffd9     # plum   : mint
    0d1f3c:ffd29a     # blue   : peach
    2d1b00:bfe6ff     # brown  : sky blue
    241036:e4ff9e     # purple : lime
  )
  pair=${themes[RANDOM % $#themes + 1]}
  printf '\e]1337;SetColors=bg=%s\a\e]1337;SetColors=fg=%s\a' ${pair%:*} ${pair#*:}
  unset themes pair
fi

# distinct highlight colors
export CLICOLOR=1   # colored ls: folders stand out
for kind in command builtin alias function precommand; do
  ZSH_HIGHLIGHT_STYLES[$kind]='fg=green,bold'
done
unset kind
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red,bold'
ZSH_HIGHLIGHT_STYLES[path]='fg=cyan,underline'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=magenta'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=magenta'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=yellow'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=yellow'

# brighter colors and random transparency
if [[ -o interactive && $TERM_PROGRAM == iTerm.app ]]; then
  for pair in blue=8ab4ff br_blue=a9c8ff magenta=ff9cf0 br_magenta=ffb8f5 red=ff7b7b br_black=a6a6b8; do
    printf '\e]1337;SetColors=%s\a' $pair
  done
  unset pair
  # percent see-through: lowest and highest
  tmin=5 tmax=20
  osascript -e "tell application \"iTerm2\" to tell current session of current window to set transparency to $(( (tmin + RANDOM % (tmax - tmin + 1)) / 100.0 ))" >/dev/null 2>&1 &!
  unset tmin tmax
fi
