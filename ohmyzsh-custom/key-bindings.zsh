# Custom key bindings (loaded after lib/key-bindings.zsh, overrides defaults).

# Use ctrl + LeftArrow or ctrl + RightArrow to move forward-word and backward-word
# can't use these two shortcuts since they conflict with macOS mission control
# shortcuts used for moving around screens
# bindkey '^[^[[C' emacs-forward-word
# bindkey '^[^[[D' emacs-backward-word

# use alt+f and alt+b to move forward-word and backward-word
bindkey 'ƒ' emacs-forward-word
bindkey '∫' emacs-backward-word

# make ctrl+p and ctrl+n the same behaviours as arrow keys
bindkey "^P" up-line-or-search
bindkey "^N" down-line-or-search

# make ctrl+u delete the text before the cursor instead of the entire line
bindkey "^U" backward-kill-line
