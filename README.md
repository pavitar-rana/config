# config

This repo is my `~/.config`.
- `home/` — dotfiles that live in `~` (symlinked back: `ln -s ~/.config/home/.zshrc ~/.zshrc` etc.)
- `aws/config` — symlinked to `~/.aws/config` (log in again for credentials)
- `homebrew/Brewfile` — `brew bundle --file=~/.config/homebrew/Brewfile`

New Mac:
```sh
git clone git@github.com:pavitar-rana/config.git ~/.config
for f in ~/.config/home/.[!.]*; do ln -sf "$f" ~/"$(basename "$f")"; done
mkdir -p ~/.aws && ln -sf ~/.config/aws/config ~/.aws/config
brew bundle --file=~/.config/homebrew/Brewfile
cd ~/.config/opencode && bun install
```
