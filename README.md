# config

Backup of my Mac setup.

| Folder | Goes to |
|---|---|
| `config/` | `~/.config/` |
| `home/` | `~/` (dotfiles: .zshrc, .gitconfig, .aerospace.toml, .p10k.zsh …) |
| `aws/config` | `~/.aws/config` (profiles only — log in again for credentials) |
| `Brewfile` | `brew bundle --file=Brewfile` |

Restore on a new Mac:

```sh
git clone git@github.com:pavitar-rana/config.git ~/dotfiles
rsync -a ~/dotfiles/config/ ~/.config/
cp ~/dotfiles/home/.[!.]* ~/
mkdir -p ~/.aws && cp ~/dotfiles/aws/config ~/.aws/config
brew bundle --file=~/dotfiles/Brewfile
cd ~/.config/opencode && bun install   # reinstall opencode plugins
```
