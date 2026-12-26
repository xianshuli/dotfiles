# dotfiles

Personal shell configuration extracted from `xianshuli/ohmyzsh`, designed to be used with the **official** `ohmyzsh/ohmyzsh` so you never have to rebase/merge upstream Oh My Zsh conflicts again.

## Structure

- `.zshrc` — Loads official Oh My Zsh with `ZSH_CUSTOM` pointing to `./ohmyzsh-custom`, theme `xianshuli`, and optionally sources `~/.zshrc.local` for machine-specific settings.
- `ohmyzsh-custom/key-bindings.zsh` — Custom `bindkey` settings (`alt+f`/`alt+b`, `^P`/`^N`, `^U`).
- `ohmyzsh-custom/general.zsh` — General settings (`EDITOR`, `CSCOPE_EDITOR`, `TERM`, `histignorespace`, `fixup_ssh_auth_sock`, `rf`, `stty -ixon -ixoff`).
- `ohmyzsh-custom/google.zsh` — Google-specific aliases, `gcert`, `P4DIFF`, `citc_snapshot()`, and guarded `g4d`/`hgd` sourcing.
- `ohmyzsh-custom/themes/xianshuli.zsh-theme` — Custom prompt based on `robbyrussell` with upstream `%1{➜%}` / `%1{✗%}` width fixes (shows `citc_snapshot()` only when loaded).
- `install.sh` — Symlinks config files into `$HOME` (backing up any existing non-symlink files) and installs official Oh My Zsh with `--unattended --keep-zshrc`.

## Setup on a New Machine

```sh
git clone git@github.com:xianshuli/dotfiles.git ~/dotfiles
sh ~/dotfiles/install.sh
exec zsh
```

## Notes for Migrating an Existing Machine

1. Put machine-specific lines (for example `pyenv init` or tool `PATH` entries) into `~/.zshrc.local`.
2. Run `sh ./install.sh` (your previous `~/.zshrc` will be backed up with a `.bak.<timestamp>` suffix).
3. If `~/.oh-my-zsh` currently points to `xianshuli/ohmyzsh`, optionally switch it to the official repo so `omz update` pulls directly from upstream:
   ```sh
   git -C ~/.oh-my-zsh remote set-url origin https://github.com/ohmyzsh/ohmyzsh.git
   ```
