# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias -- -='cd -'

# clear
alias c='clear'
alias cls='clear'

# List files
if [ -x "$(command -v eza)" ]; then
    alias l='eza --group-directories-first --time-style=relative'
    alias ll='eza --group-directories-first --time-style=relative -lah'
    alias la='eza --group-directories-first --time-style=relative -A'
else
    alias l='ls -CF'
    alias ll='ls -lah'
    alias la='ls -A'
fi

# zellij
alias zs='zellij -s'
alias zls='zellij ls'
alias za='zellij attach'
alias zk='zellij kill-session'
alias zka='zellij all-kill-sessions'
alias zd='zellij delete-session'
alias zda='zellij all-delete-sessions'

# git
alias gs='git status'
alias gd='git diff'
