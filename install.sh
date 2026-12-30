#!/bin/sh
set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

link_file() {
  src="$1"
  dst="$2"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    backup="${dst}.bak.$(date +%Y%m%d%H%M%S)"
    echo "Backing up existing $dst -> $backup"
    mv "$dst" "$backup"
  fi
  ln -sf "$src" "$dst"
  echo "Linked $dst -> $src"
}

clone_if_missing() {
  url="$1"
  dst="$2"
  if [ ! -d "$dst/.git" ]; then
    rm -rf "$dst"
    git clone --depth=1 "$url" "$dst"
  else
    echo "Already installed: $dst (skipping clone)."
  fi
}

# 1. Link shell, editor, and SSH configs managed in this repo.
link_file "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/.vimrc" "$HOME/.vimrc"

mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"
chmod 600 "$DOTFILES_DIR/ssh/config"
link_file "$DOTFILES_DIR/ssh/config" "$HOME/.ssh/config"

# 2. Install official Oh My Zsh if not already present (without overwriting .zshrc).
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
else
  echo "Oh My Zsh already exists at $HOME/.oh-my-zsh (skipping install)."
fi

# 3. Install official amix/vimrc if not already present (we manage ~/.vimrc ourselves).
if [ ! -d "$HOME/.vim_runtime" ]; then
  git clone --depth=1 https://github.com/amix/vimrc.git "$HOME/.vim_runtime"
else
  echo "amix/vimrc already exists at $HOME/.vim_runtime (skipping clone)."
fi

# 4. Link custom cscope plugin and clone extra Vim plugins into ~/.vim_runtime/my_plugins.
mkdir -p "$HOME/.vim_runtime/my_plugins"
link_file "$DOTFILES_DIR/vim/my_plugins/cscope" "$HOME/.vim_runtime/my_plugins/cscope"
clone_if_missing https://github.com/ntpeters/vim-better-whitespace.git "$HOME/.vim_runtime/my_plugins/vim-better-whitespace"
clone_if_missing https://github.com/ojroques/vim-oscyank.git "$HOME/.vim_runtime/my_plugins/vim-oscyank"

# 5. macOS-only configs.
if [ "$(uname -s)" = "Darwin" ]; then
  mkdir -p "$HOME/.config/karabiner"
  link_file "$DOTFILES_DIR/karabiner/karabiner.json" "$HOME/.config/karabiner/karabiner.json"
  echo "Note: iTerm2 profiles are saved under $DOTFILES_DIR/iterm2/ (import via iTerm2 Preferences -> Profiles -> Other Actions -> Import JSON Profiles)."
fi

# Optional: uncomment or add more files once you move them into this repo.
# [ -f "$DOTFILES_DIR/.tmux.conf" ] && link_file "$DOTFILES_DIR/.tmux.conf" "$HOME/.tmux.conf"
# [ -f "$DOTFILES_DIR/.gitconfig" ] && link_file "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"

echo "Done! Run 'exec zsh' to reload your shell."
