##############################
# Environmet Variables
##############################

export CLICOLOR=true
export LSCOLORS='exfxcxdxbxGxDxabagacad'
export LS_COLORS='di=34:ln=35:so=32:pi=33:ex=31:bd=36;01:cd=33;01:su=31;40;07:sg=36;40;07:tw=32;40;07:ow=33;40;07:'
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='bg=black'
export EDITOR=nvim
export HISTFILE=~/.zsh_history
export HISTSIZE=1000000
export SAVEHIST=1000000
export LANG=en_US.UTF-8

# 1Password SSH agent (ssh-keygen uses it for Git commit signing)
# Keep the forwarded agent when connected via SSH with agent forwarding.
if [ -z "$SSH_CONNECTION" ] || [ -z "$SSH_AUTH_SOCK" ]; then
    export SSH_AUTH_SOCK="$HOME/.1password/agent.sock"
fi

# brew PATH setting
if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# my binary setting
export MYBIN="$HOME/bin"
export PATH="$MYBIN:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# src dir setting
export SRCDIR=$HOME/src

# exclude waiting time
KEYTIMEOUT=1

# fzf settings
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'
