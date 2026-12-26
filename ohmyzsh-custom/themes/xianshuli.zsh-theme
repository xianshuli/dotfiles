# Custom Oh My Zsh theme based on robbyrussell, with citc snapshot number.

# Return current citc snapshot, for inclusion in prompt.
citc_snapshot() {
  if [[ "$(pwd)" =~ (\/google\/src\/cloud\/[^\/]+\/[^\/]+\/).* ]]; then
    local CITC_DIR="${match[1]}"
    local SNAPSHOT_VERSION_FILE="$CITC_DIR.citc/snapshot_version"
    if [ -f "$SNAPSHOT_VERSION_FILE" ]; then
      echo -n "#"
      cat "${SNAPSHOT_VERSION_FILE}"
    fi
  fi
}

PROMPT="%(?:%{$fg_bold[green]%}%1{➜%} :%{$fg_bold[red]%}%1{➜%} )"
PROMPT+=' %{$fg[grey]%}%n@%m %{$fg[cyan]%}%~%{$fg[yellow]%}$(citc_snapshot)%{$reset_color%} $(git_prompt_info)'

ZSH_THEME_GIT_PROMPT_PREFIX="%{$fg_bold[blue]%}git:(%{$fg[red]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%} "
ZSH_THEME_GIT_PROMPT_DIRTY="%{$fg[blue]%}) %{$fg[yellow]%}%1{✗%}"
ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg[blue]%})"
