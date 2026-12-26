# Custom Oh My Zsh theme based on robbyrussell.
# Shows citc snapshot automatically when citc_snapshot() is loaded (e.g. from google.zsh).

PROMPT="%(?:%{$fg_bold[green]%}%1{➜%} :%{$fg_bold[red]%}%1{➜%} )"
PROMPT+=' %{$fg[grey]%}%n@%m %{$fg[cyan]%}%~'
if (( $+functions[citc_snapshot] )); then
  PROMPT+='%{$fg[yellow]%}$(citc_snapshot)'
fi
PROMPT+='%{$reset_color%} $(git_prompt_info)'

ZSH_THEME_GIT_PROMPT_PREFIX="%{$fg_bold[blue]%}git:(%{$fg[red]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%} "
ZSH_THEME_GIT_PROMPT_DIRTY="%{$fg[blue]%}) %{$fg[yellow]%}%1{✗%}"
ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg[blue]%})"
