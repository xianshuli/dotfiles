# dotfiles

Personal shell and editor configuration extracted from `xianshuli/ohmyzsh` and `xianshuli/vimrc`. Designed to sit cleanly on top of the **official** `ohmyzsh/ohmyzsh` and `amix/vimrc` repositories so you never have to rebase or resolve merge conflicts when updating upstream.

## Structure

```text
dotfiles/
├── .zshrc                                   # Loads official Oh My Zsh + ZSH_CUSTOM + optional ~/.zshrc.local
├── .vimrc                                   # Sets g:pathogen_disabled, loads official amix/vimrc + personal overrides
├── install.sh                               # Bootstrap script for new machines (symlinks + upstream installs)
├── ohmyzsh-custom/
│   ├── key-bindings.zsh                     # Custom bindkey overrides (alt+f/b, ^P/^N, ^U)
│   ├── general.zsh                          # General shell settings, fixup_ssh_auth_sock, rf(), stty
│   ├── google.zsh                           # Google VM aliases, gcert(), P4DIFF, citc_snapshot(), guarded g4d/hgd
│   └── themes/
│       └── xianshuli.zsh-theme              # robbyrussell-based prompt (shows citc_snapshot() only when loaded)
└── vim/
    ├── my_configs.vim                       # Personal Vim settings & plugin overrides (ctrlp, NERDTree, lightline, YCM, oscyank)
    ├── google.vim                           # Google VM Vim settings (guarded google.vim, Glug ycm, ciderlsp)
    └── my_plugins/
        └── cscope/plugin/cscope_maps.vim    # Custom cscope mappings
```

## Setup on a New Machine

Install basic tools first if needed (e.g. Ubuntu/Debian: `sudo apt update && sudo apt install -y git zsh curl vim`).

```sh
git clone git@github.com:xianshuli/dotfiles.git ~/dotfiles
sh ~/dotfiles/install.sh
exec zsh
```

> If the new machine does not have SSH keys configured yet and the repo is public, use the HTTPS URL (`https://github.com/xianshuli/dotfiles.git`).

`install.sh` automatically:
1. Backs up any existing non-symlink `~/.zshrc` / `~/.vimrc` (with a `.bak.<timestamp>` suffix) and creates symlinks into this repo.
2. Installs official `ohmyzsh/ohmyzsh` to `~/.oh-my-zsh` (with `--unattended --keep-zshrc`).
3. Installs official `amix/vimrc` to `~/.vim_runtime`.
4. Links `vim/my_plugins/cscope` and clones `vim-better-whitespace` and `vim-oscyank` into `~/.vim_runtime/my_plugins/`.

## Updating Upstream & Personal Configs

- **Oh My Zsh**: run `omz update` (or accept the periodic upgrade prompt).
- **Vim runtime (`amix/vimrc`)**: run `git -C ~/.vim_runtime pull`.
- **Personal configs**: `git pull` / `git commit && git push` inside `~/dotfiles`.
- **Machine-local overrides** (not tracked in Git): put them in `~/.zshrc.local` and `~/.vimrc.local`.

## Notes for Migrating an Existing Machine

1. Move machine-specific lines (e.g. `pyenv init` or tool `PATH` entries) from your existing `~/.zshrc` into `~/.zshrc.local`.
2. Run `sh ./install.sh` (existing `~/.zshrc` / `~/.vimrc` will be backed up automatically).
3. If `~/.oh-my-zsh` currently points to `xianshuli/ohmyzsh`, optionally switch it to the official repo:
   ```sh
   git -C ~/.oh-my-zsh remote set-url origin https://github.com/ohmyzsh/ohmyzsh.git
   ```
4. If `~/.vim_runtime` currently points to `xianshuli/vimrc`, optionally switch it to the official repo:
   ```sh
   git -C ~/.vim_runtime remote set-url origin https://github.com/amix/vimrc.git
   ```
