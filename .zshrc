setopt interactive_comments

########################################### INIT ENVS  ##########################################
export ATUIN_CONFIG_DIR=/root/.config/atuin/
export ZDOTDIR="$HOME/"
export HISTFILE="$ZDOTDIR/.zhistory"    # History filepath
export HISTSIZE=10000                   # Maximum events for internal history
export SAVEHIST=10000                   # Maximum events in history file
export EDITOR="nvim"
export VISUAL="nvim"
export CHROME_EXECUTABLE="/usr/bin/chromium-browser"
# export XDG_CONFIG_HOME="$HOME"
export XDG_DATA_HOME="$XDG_CONFIG_HOME/local/share"
export XDG_CACHE_HOME="$XDG_CONFIG_HOME/cache"
export WORKSPACE="/home/$NAME/code/"
export JAVA_HOME="$JAVA_HOME:/root/.sdkman/candidates/java/current"
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_STUDIO_HOME="/opt/android-studio"

# Setup path
export PATH="/usr/local/share/neovim/bin:$PATH"
export PATH="$HOME/.config/go_1_24/bin:$PATH"
export PATH="$HOME/.config/Hilbish:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.sdkman/candidates/java/current/bin:$PATH"
export PATH="/usr/local/share/flutter/bin:$PATH"
export PATH="/snap/bin:$PATH"
export PATH="$ANDROID_STUDIO_HOME/bin:$PATH"
export PATH="$PATH":"$HOME/.pub-cache/bin"

# Android
# C:\Users\fabya\AppData\Local\Android\Sdk
export ANDROID_SDK_ROOT="/root/Android/Sdk"
export PATH="$ANDROID_SDK_ROOT/emulator:$ANDROID_SDK_ROOT/platform-tools:$PATH"
alias win_adb="/mnt/c/Users/fabya/AppData/Local/Android/Sdk/platform-tools/adb.exe"
alias win_ipconfig="/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -Command 'ipconfig'"
alias win_emulator="/mnt/c/Users/fabya/AppData/Local/Android/Sdk/emulator/emulator.exe"
# export ANDROID_ADB_SERVER_PORT="6565"
# export ANDROID_ADB_SERVER_ADDRESS="192.168.100.89"
unset ANDROID_ADB_SERVER_PORT ANDROID_ADB_SERVER_ADDRESS
# export ADB_SERVER_SOCKET="tcp:192.168.100.89:5037"
alias win_flutter="/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -Command 'flutter'"
alias win_dart="/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -Command 'dart'"
alias win_firebase="/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -Command 'firebase'"
alias win_flutterfire="/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -Command \"& 'C:\\Users\\fabya\\AppData\\Local\\Pub\\Cache\\bin\\flutterfire.bat'\""

# Source envs
. "$HOME/.cargo/env"
. "$HOME/.atuin/bin/env"
. "$HOME/.local/bin/env"
. "$HOME/.zshenv"

export XDG_CONFIG_HOME="/root/.config"
###########################################   END ENVS   #########################################

########################################### INIT ALIASES #########################################
alias lzd='lazydocker'
alias lzg='lazygit'
alias config="git --git-dir=$HOME/.dotfiles --work-tree=$HOME"
alias components="git --git-dir=${WORKSPACE}arkon-workflows-components/.git --work-tree=${WORKSPACE}arkon-workflows-components"
alias workflows="git --git-dir=${WORKSPACE}arkon-workflows/.git --work-tree=${WORKSPACE}arkon-workflows"
alias process="git --git-dir=${WORKSPACE}arkon-business_processes/.git --work-tree=${WORKSPACE}arkon-business_processes"
alias ll='ls -alF'
alias la='ls -A'
alias l="eza -l --icons -a"
alias neovide="/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -Command 'neovide --wsl --neovim-bin /usr/local/share/neovim/bin/nvim'"
alias minivim="/usr/local/share/neovim/bin/nvim -u /root/.config/nvim/min-init.vim"
alias nv=neovide
alias neovim="/usr/local/share/neovim/bin/nvim -u /root/.config/nvim/init.lua"
alias c="clear"
alias cls=c
alias cl=c
alias fzf="fzf --layout reverse --height 60% --border --preview 'batcat --color=always {}' --bind 'focus:transform-header:file --brief {}'"
alias ff=fzf
alias f=fzf
alias fed="fzf -m --preview='batcat --color=always {}' --bind 'enter:become(nvim {+})'"
alias fedm="fzf -m --preview='batcat --color=always {}' --bind 'enter:become(/usr/local/share/neovim_11/bin/nvim -u /root/.config/nvim/min-init.vim {+})'"
alias fedn="fzf -m --preview='batcat --color=always {}' --bind 'enter:become(/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -Command neovide --wsl --neovim-bin /usr/local/share/neovim/bin/nvim {+})'"
alias zl="zellij"
alias zls="zellij -s"
alias gs='git status'
alias ga='git add'
alias gp='git push'
alias gpo='git push origin'
alias gtd='git tag --delete'
alias gtdr='git tag --delete origin'
alias gr='git branch -r'
alias gplo='git pull origin'
alias gb='git branch '
alias gc='git commit'
alias gd='git diff'
alias gco='git checkout '
alias gl='git log'
alias gr='git remote'
alias grs='git remote show'
alias glo='git log --pretty="oneline"'
alias glol='git log --graph --oneline --decorate'
alias lservs='sudo lsof -i -n -P | grep TCP | more'
alias catx='bat'
alias fzff="fzf --walker-root=/home/fabyangahezz/code --bind 'enter:become(bat --style=plain {})'"

########################################### END ALIASES ###########################################


########################################### INIT CONFIGS ##########################################
# eval "$(zellij setup --generate-auto-start zsh)"
# MY_ZELLIJ_SESSION_NAME='λ spidy'

# if [[ -z $ZELLIJ_SESSION_NAME ]]; then
#   echo "Attaching session $MY_ZELLIJ_SESSION_NAME"
#   zellij attach -c $MY_ZELLIJ_SESSION_NAME
# else
#   echo "Zellij '$ZELLIJ_SESSION_NAME' already running...skipping."
# fi

# Zsh plugin
eval "$(starship init zsh)"

# Better cd
eval "$(zoxide init zsh)"

# Shell history utility
# [[ -f $HOME/.bash-preexec.sh ]] && source $HOME/.bash-preexec.sh
[[ -f ~/.bash-preexec.sh ]] && source ~/.bash-preexec.sh
eval "$(atuin init zsh)"

# JVM manager
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
. "$HOME/.local/bin/env"
########################################### END CONFIGS  ##########################################

###########################################  INIT OPTS  ###########################################
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
setopt HIST_SAVE_NO_DUPS         # Do not write a duplicate event to the history file.
unsetopt HIST_SAVE_NO_DUPS       # Write a duplicate event to the history file
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"
autoload -U compinit; compinit
_comp_options+=(globdots) # With hidden files
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
###########################################  END OPTS   ###########################################

# >>> coursier install directory >>>
export PATH="$PATH:/root/local/share/coursier/bin"
# <<< coursier install directory <<<

export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
