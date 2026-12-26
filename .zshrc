# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Use custom configs tracked in this dotfiles repo (works through symlinks).
ZSH_CUSTOM="${${(%):-%x}:A:h}/ohmyzsh-custom"

# Custom theme (defined in ohmyzsh-custom/themes/xianshuli.zsh-theme).
ZSH_THEME="xianshuli"

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
plugins=(git)

source "$ZSH/oh-my-zsh.sh"

# Optional machine-local overrides (not tracked in git).
if [[ -f "$HOME/.zshrc.local" ]]; then
  source "$HOME/.zshrc.local"
fi
