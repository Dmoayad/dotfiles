#!/bin/sh
# zmodload zsh/zprof
# HISTFILE="$XDG_DATA_HOME"/zsh/history
HISTSIZE=1000000
SAVEHIST=1000000
export PATH="$HOME/.local/bin":$PATH
export MANPAGER='nvim +Man!'
export MANWIDTH=999
export PATH=$HOME/.cargo/bin:$PATH
export PATH=$HOME/.local/share/go/bin:$PATH
export GOPATH=$HOME/.local/share/go
export PATH=$HOME/.fnm:$PATH
export PATH=$HOME/.node_modules/.bin:$PATH
# export PATH="/opt/homebrew/opt/ncurses/bin:$PATH"
export EDITOR="nvim"
export PATH="$HOME/.local/share/neovim/bin:$PATH"
export PATH=$HOME/bin:/usr/local/bin:$PATH
export TMUX_CONFIG_HOME="$HOME/.config/tmux"
export TMUX_CONF="$TMUX_CONFIG_HOME/tmux.conf"
export TF_PLUGIN_CACHE_DIR="$HOME/.terraform.d/plugin-cache"

# Standard Java Approach
# export JAVA_HOME="/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home"
# export PATH="$JAVA_HOME/bin:$PATH"

# java versions management via jenv
export PATH="$HOME/.jenv/bin:$PATH"

# gpg controls ssh
export SSH_AUTH_SOCK="$(gpgconf --list-dirs agent-ssh-socket)"
export GPG_TTY="$(tty)"



autoload -Uz compinit && compinit -C

# jenv eval
command -v jenv >/dev/null && eval "$(jenv init -)"
command -v fnm >/dev/null && eval "$(fnm env)"
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"
# eval "$(pip completion --zsh)"
# compctl -K _pip_completion pip3
# eval "$(pixi completion --shell zsh)"

# keybinds
bindkey '^I' complete-word # tab          | complete
# bindkey '^[[Z' autosuggest-accept # shift + tab  | autosuggest
bindkey '^ ' autosuggest-accept

case "$(uname -s)" in

Darwin)
    # docker mcp refuses to run unless Docker Desktop is up; skip that check when OrbStack is the engine
    [ -d /Applications/OrbStack.app ] && export DOCKER_MCP_IN_CONTAINER=1

    # if [ 0 -eq $( (ps aux | grep -v grep | grep -ci gpg-agent)) ]; then
    #     # echo "gpg is now running"
    #     eval "$(gpg-agent --enable-ssh-support --daemon)"
    # fi
    #
    # # >>> conda initialize >>>
    # # !! Contents within this block are managed by 'conda init' !!
    # __conda_setup="$('/opt/homebrew/Caskroom/miniconda/base/bin/conda' 'shell.zsh' 'hook' 2>/dev/null)"
    # if [ $? -eq 0 ]; then
    #     eval "$__conda_setup"
    # else
    #     if [ -f "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh" ]; then
    #         . "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh"
    #     else
    #         export PATH="/opt/homebrew/Caskroom/miniconda/base/bin:$PATH"
    #     fi
    # fi
    # unset __conda_setup
    # <<< conda initialize <<<
    ;;

Linux)

    gpgconf --launch gpg-agent
    gpg-connect-agent updatestartuptty /bye >/dev/null 2>&1

    # Omarchy installs its tools (node, gh, claude, ...) through mise; bash gets this from Omarchy's rc
    command -v mise >/dev/null && eval "$(mise activate zsh)"

    # >>> conda initialize >>>
    # !! Contents within this block are managed by 'conda init' !!
    __conda_setup="$('$HOME/.miniconda/bin/conda' 'shell.zsh' 'hook' 2>/dev/null)"
    if [ $? -eq 0 ]; then
        eval "$__conda_setup"
    else
        if [ -f "$HOME/.miniconda/etc/profile.d/conda.sh" ]; then
            . "$HOME/.miniconda/etc/profile.d/conda.sh"
        else
            export PATH="$HOME/.miniconda/bin:$PATH"
        fi
    fi
    unset __conda_setup
    # <<< conda initialize <<<

    ;;

CYGWIN* | MINGW32* | MSYS* | MINGW*)
    # echo 'MS Windows'
    ;;
*)
    # echo 'Other OS'
    ;;
esac

# zprof
