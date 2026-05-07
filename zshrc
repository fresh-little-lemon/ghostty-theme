# Minimal zsh setup for Ghostty.

alias ls='ls --color=auto'
if command -v eza >/dev/null 2>&1; then
    alias ll='eza -la --group-directories-first --icons=auto'
    alias la='eza -a --group-directories-first --icons=auto'
    alias l='eza --group-directories-first --icons=auto'
else
    alias ll='ls -alF --color=auto'
    alias la='ls -A --color=auto'
    alias l='ls -CF --color=auto'
fi

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS

autoload -Uz compinit
compinit

typeset -ga ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=246'

if [ -f /opt/ros/jazzy/setup.zsh ]; then
    . /opt/ros/jazzy/setup.zsh
fi

if [ -f "$HOME/.xmake/profile" ]; then
    . "$HOME/.xmake/profile"
fi

export NVM_DIR="$HOME/.nvm"
if [ -s "$NVM_DIR/nvm.sh" ]; then
    . "$NVM_DIR/nvm.sh"
fi

if [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

if [ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ]; then
    . "$HOME/miniconda3/etc/profile.d/conda.sh"
fi

if [ -f "$HOME/.openclaw/completions/openclaw.zsh" ]; then
    . "$HOME/.openclaw/completions/openclaw.zsh"
fi

if [[ "${TERM_PROGRAM:-}" == "ghostty" && -x "$HOME/.local/bin/starship" ]]; then
    _ghostty_scheme=""
    if command -v gsettings >/dev/null 2>&1; then
        _ghostty_scheme="$(gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null || true)"
    fi
    if [[ "$_ghostty_scheme" == *dark* ]]; then
        export STARSHIP_CONFIG="$HOME/.config/starship-dark.toml"
        ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=242'
    else
        export STARSHIP_CONFIG="$HOME/.config/starship-light.toml"
        ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=246'
    fi
    unset _ghostty_scheme
    eval "$("$HOME/.local/bin/starship" init zsh)"
fi

if [ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
    . /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

if [ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
    . /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# Word-wise cursor movement for Ghostty/xterm-style Ctrl+Left and Ctrl+Right.
for keymap in emacs viins; do
    bindkey -M "$keymap" '^[[1;5D' backward-word
    bindkey -M "$keymap" '^[[1;5C' forward-word
done

# In Ghostty, Ctrl+Backspace commonly arrives as ^H even when the dedicated
# keybind path is not triggered. Keep plain Backspace on ^? unchanged.
if [[ "${TERM_PROGRAM:-}" == "ghostty" ]]; then
    for keymap in emacs viins; do
        bindkey -M "$keymap" '^H' backward-kill-word
    done
fi
