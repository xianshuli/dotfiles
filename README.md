# dotfiles

Personal shell, editor, SSH, and macOS configuration consolidated from `xianshuli/ohmyzsh`, `xianshuli/vimrc`, and `configFileBackup`. Designed to sit cleanly on top of the **official** `ohmyzsh/ohmyzsh` and `amix/vimrc` repositories so you never have to rebase or resolve merge conflicts when updating upstream.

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
├── vim/
│   ├── my_configs.vim                       # Personal Vim settings & plugin overrides (ctrlp, NERDTree, lightline, YCM, oscyank)
│   ├── google.vim                           # Google VM Vim settings (guarded google.vim, Glug ycm, ciderlsp)
│   └── my_plugins/
│       └── cscope/plugin/cscope_maps.vim    # Custom cscope mappings
├── ssh/
│   └── config                               # SSH keepalive & Google VM tmux -CC auto-attach (linked to ~/.ssh/config)
├── karabiner/
│   ├── karabiner.json                       # macOS Karabiner rules (ctrl+pnbf arrows, ctrl+fn media keys)
│   └── README.md                            # Origin notes for karabiner.json
└── iterm2/
    ├── tmux.json                            # Exported iTerm2 profile for tmux integration
    └── On my mac.json                       # Exported iTerm2 profile for local Mac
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
1. Backs up any existing non-symlink target file (with a `.bak.<timestamp>` suffix) and symlinks `.zshrc`, `.vimrc`, and `ssh/config` (setting `~/.ssh` to `700` and `ssh/config` to `600`).
2. Installs official `ohmyzsh/ohmyzsh` to `~/.oh-my-zsh` (with `--unattended --keep-zshrc`).
3. Installs official `amix/vimrc` to `~/.vim_runtime`.
4. Links `vim/my_plugins/cscope` and clones `vim-better-whitespace` and `vim-oscyank` into `~/.vim_runtime/my_plugins/`.
5. On macOS (`Darwin`), links `karabiner/karabiner.json` to `~/.config/karabiner/karabiner.json` and prints a reminder to import the iTerm2 JSON profiles.

## Extra Setup Notes (macOS / tmux / git)

- **iTerm2 profiles**: import `iterm2/tmux.json` and `iterm2/On my mac.json` via `iTerm2 -> Preferences -> Profiles -> Other Actions -> Import JSON Profiles`.
- **iTerm2 + tmux integration**:
  - Add `set-option -g default-shell /usr/bin/zsh` to `~/.tmux.conf` on remote VMs if tmux does not default to zsh.
  - Attach with `tmux -CC attach -d` for full screen sizing.
  - Uncheck `Profiles -> General -> Applications in terminal may change the title` to keep tab titles stable.
  - Check `General -> tmux -> Automatically bury the tmux client session after connecting`.
  - Check `View -> Size Changes Update Profile` to adjust font size across tmux tabs.
- **Git defaults**:
  ```sh
  git config --global merge.tool vimdiff
  git config --global core.editor vim
  ```

## Updating Upstream & Personal Configs

- **Oh My Zsh**: run `omz update` (or accept the periodic upgrade prompt).
- **Vim runtime (`amix/vimrc`)**: run `git -C ~/.vim_runtime pull`.
- **Personal configs**: `git pull` / `git commit && git push` inside `~/dotfiles`.
- **Machine-local overrides** (not tracked in Git): put them in `~/.zshrc.local` and `~/.vimrc.local`.

## Notes for Migrating an Existing Machine

1. Move machine-specific lines (e.g. `pyenv init` or tool `PATH` entries) from your existing `~/.zshrc` into `~/.zshrc.local`.
2. Run `sh ./install.sh` (existing non-symlink files will be backed up automatically).
3. If `~/.oh-my-zsh` currently points to `xianshuli/ohmyzsh`, optionally switch it to the official repo:
   ```sh
   git -C ~/.oh-my-zsh remote set-url origin https://github.com/ohmyzsh/ohmyzsh.git
   ```
4. If `~/.vim_runtime` currently points to `xianshuli/vimrc`, optionally switch it to the official repo:
   ```sh
   git -C ~/.vim_runtime remote set-url origin https://github.com/amix/vimrc.git
   ```
