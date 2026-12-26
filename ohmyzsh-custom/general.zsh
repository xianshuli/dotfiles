# General shell settings extracted from ohmyzsh fork.

# disable shared history among sessions
# setopt noincappendhistory
# setopt nosharehistory
setopt histignorespace

export CSCOPE_EDITOR=vim
export EDITOR=vim
export TERM=xterm-256color

# function to fix "Could not connect to $SSH_AUTH_SOCK" issue in tmux
fixup_ssh_auth_sock() {
  if [[ -n ${SSH_AUTH_SOCK} && ! -e ${SSH_AUTH_SOCK} ]]; then
    local new_sock=$(echo /tmp/ssh-*/agent.*(=UNomY1))
    if [[ -n ${new_sock} ]]; then
      export SSH_AUTH_SOCK=${new_sock}
    fi
  fi
}
if [[ -n ${SSH_AUTH_SOCK} ]]; then
  autoload -Uz add-zsh-hook
  add-zsh-hook preexec fixup_ssh_auth_sock
fi

# this function supports searching files by file name
# to search under current directory, use 'rf filename'
# to search under specific directory, use 'rf filename directory'
# reference: https://github.com/BurntSushi/ripgrep/issues/193#issuecomment-643338962
rf() {
  if [ -z "$2" ]; then
    rg --files | rg "$1"
  else
    rg --files "$2" | rg "$1"
  fi
}

# disable XON/XOFF (resume/pause) flow control characters to free up
# ctrl+s and ctrl+q shortcuts
if [[ -t 0 ]]; then
  stty -ixon -ixoff
fi
