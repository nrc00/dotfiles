# NOTE: only for zshrc
# any login manager usually handles it without this line 
# uwsm for hyprland
if uwsm check may-start; then
  exec uwsm start hyprland.desktop
fi

if [[ -z "$TERM" || "$TERM" == "dumb" ]]; then
  export TERM=xterm-256color
fi

# Keep PATH free of duplicate entries, even in nested shells.
typeset -U path
path=($path)

[[ -d "$HOME/.local/share/zsh" ]] || mkdir -p "$HOME/.local/share/zsh"

if [[ -r /etc/profile.d/nix-daemon.sh ]]; then
  source /etc/profile.d/nix-daemon.sh
fi

if [[ -n "$GHOSTTY_RESOURCES_DIR" ]]; then
  _ghostty_integration="$GHOSTTY_RESOURCES_DIR/shell-integration/zsh/ghostty-integration"
  [[ -r "$_ghostty_integration" ]] && source "$_ghostty_integration"
  unset _ghostty_integration
fi

if [[ -n "$KITTY_INSTALLATION_DIR" ]]; then
  export KITTY_SHELL_INTEGRATION="enabled"

  if [[ -r /usr/lib/kitty/shell-integration/zsh/kitty.zsh ]]; then
    source /usr/lib/kitty/shell-integration/zsh/kitty.zsh
  fi
fi

if [[ -n "${WEZTERM_PANE}${WEZTERM_UNIX_SOCKET}" ]] &&
  [[ -r /etc/profile.d/wezterm.sh ]]; then
  source /etc/profile.d/wezterm.sh
fi

export EDITOR="nvim"
export VISUAL="$EDITOR"

if [[ -x /home/linuxbrew/.linuxbrew/bin/brew ]]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
  # Arch/system tools must win over Homebrew duplicates (util-linux, llvm, node, go, ...).
  export PATH="/usr/local/sbin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:${PATH}"
fi

case ":$PATH:" in
*":/home/kola/.lmstudio/bin:"*) ;;
*) export PATH="$PATH:/home/kola/.lmstudio/bin" ;;
esac

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt EXTENDED_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY

setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt INTERACTIVE_COMMENTS
setopt CORRECT
setopt EXTENDED_GLOB
setopt NO_BEEP

[[ -d "$HOME/.cache" ]] || mkdir -p "$HOME/.cache"

typeset -gU fpath
fpath=(/usr/share/zsh/site-functions $fpath)

if [[ -d /usr/share/zsh/plugins/zsh-completions/src ]]; then
  fpath=(/usr/share/zsh/plugins/zsh-completions/src $fpath)
elif [[ -n "$HOMEBREW_PREFIX" ]] &&
  [[ -d "$HOMEBREW_PREFIX/share/zsh-completions" ]]; then
  fpath=("$HOMEBREW_PREFIX/share/zsh-completions" $fpath)
fi

zstyle ':completion:*' matcher-list \
  'm:{a-zA-Z}={A-Za-z}' \
  'r:|=*' \
  'l:|=* r:|=*'

zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

zstyle ':completion:*:descriptions' format \
  '%F{yellow}-- %d --%f'

zstyle ':completion:*:warnings' format \
  '%F{red}no matches%f'

if [[ -r /usr/share/zsh/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh
fi

autoload -Uz compinit

if ((! $+functions[compdef])); then

  if [[ -f "$HOME/.cache/zcompdump" ]] &&
    [[ "$HOME/.cache/zcompdump" -nt "$HOME/.zshrc" ]] &&
    [[ -z "$(find "$HOME/.cache/zcompdump" -mtime +1 -print -quit 2>/dev/null)" ]]; then
    compinit -C -d "$HOME/.cache/zcompdump"
  else
    compinit -d "$HOME/.cache/zcompdump"
  fi
fi

SPROMPT='zsh: correct %F{red}%R%f to %F{green}%r%f [nyae]? '

zmodload zsh/terminfo

bindkey -e

[[ -n "${terminfo[kdch1]}" ]] &&
  bindkey "${terminfo[kdch1]}" delete-char

[[ -n "${terminfo[khome]}" ]] &&
  bindkey "${terminfo[khome]}" beginning-of-line

[[ -n "${terminfo[kend]}" ]] &&
  bindkey "${terminfo[kend]}" end-of-line

[[ -z "${terminfo[kdch1]}" ]] &&
  bindkey '^[[3~' delete-char

[[ -z "${terminfo[khome]}" ]] &&
  bindkey '^[[H' beginning-of-line

[[ -z "${terminfo[kend]}" ]] &&
  bindkey '^[[F' end-of-line

if [[ -r /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh

  bindkey "${terminfo[kcuu1]:-^[[A}" history-substring-search-up
  bindkey "${terminfo[kcud1]:-^[[B}" history-substring-search-down
fi

if [[ -r /usr/share/fzf/key-bindings.zsh ]]; then
  source /usr/share/fzf/key-bindings.zsh
fi

if [[ -r /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
fi

if (($+commands[starship])); then
  eval "$(starship init zsh)"
fi

if (($+commands[zoxide])); then
  eval "$(zoxide init zsh)"
fi

if [[ -r /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# Final de-duplication: `export PATH=` does not honor typeset -U.
typeset -U path
path=($path)


