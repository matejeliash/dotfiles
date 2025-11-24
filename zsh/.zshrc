# Path to your oh-my-zsh installation (if you use it)

# Set the prompt style (use plain prompt here, or your preferred plugin)
PROMPT='%F{green}%n@%m%f %F{yellow}%~%f %# '

# Enable some common options
setopt autocd             # cd into a directory by typing its name
setopt correct            # autocorrect command spelling mistakes
setopt hist_ignore_dups   # don't record duplicate commands in history
setopt share_history      # share command history across all sessions

# History settings
HISTSIZE=5000
SAVEHIST=5000
HISTFILE=~/.zsh_history

# Enable and configure the completion system
autoload -Uz compinit
compinit
#bindkey -v

# 
source <(fzf --zsh)


# Set menu selection mode for tab-completion
zstyle ':completion:*' menu select

# Aliases
alias ll='ls -lah'
alias la='ls -lha'
alias gs='git status'
alias ..='cd ..'
alias ...='cd ../..'

alias dv-avc-1080='yt-dlp -f  "bestvideo[height<=1080][vcodec^=avc1]+140" '

# Path additions
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi

export PATH="$PATH:$HOME/go/bin"



# Enable syntax highlighting if you have the plugin
 source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
 source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Key bindings (optional)
bindkey "^R" history-incremental-search-backward

# Custom functions
mkcd() {
  mkdir -p "$1"
  cd "$1"
}

enable_deep_sleep() {
    echo "deep" | sudo tee /sys/power/mem_sleep > /dev/null
    notify-send "Deep sleep mode enabled"
}

#dv-avc-1080(){
#    VIDEO_ID="$(yt-dlp -F "$1"  | grep "avc"  | grep "1080p" | cut -d ' ' -f 1)"
#    echo "$VIDEO_ID"
#
#    yt-dlp -f "${VIDEO_ID}+140" "$1"
#
#}

# Load plugins manually (if not using a framework like oh-my-zsh)
# source /path/to/other/plugin.zsh

# Export default editor
export EDITOR=nvim

export _JAVA_AWT_WM_NONREPARENTING=1
export GDK_BACKEND=wayland


export ANDROID_SDK_ROOT=~/Android/Sdk
# export PATH=$PATH:$ANDROID_SDK_ROOT/platform-tools\n
# export ANDROID_SDK_ROOT=~/Android/Sdk
# export ANDROID_HOME=/home/melias/Android/Sdk\nexport ANDROID_SDK_ROOT=/
