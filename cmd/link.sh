#!/usr/bin/env bash

[ ! -e ~/.hammerspoon ] && ln -sn ~/projects/dotfiles/.hammerspoon ~/.hammerspoon
[ ! -e ~/.config/karabiner ] && ln -sn ~/projects/dotfiles/karabiner ~/.config/karabiner
[ ! -e ~/.config/fish ] && ln -sn ~/projects/dotfiles/fish ~/.config/fish
[ ! -e ~/.config/git ] && ln -sn ~/projects/dotfiles/git ~/.config/git
[ ! -e ~/.config/kitty ] && ln -sn ~/projects/dotfiles/kitty ~/.config/kitty
[ ! -e ~/.config/ghostty ] && ln -sn ~/projects/dotfiles/ghostty ~/.config/ghostty
[ ! -e ~/.config/yazi ] && ln -sn ~/projects/dotfiles/yazi ~/.config/yazi

[ ! -e ~/Library/Application\ Support/Code/User/settings.json ] && ln -sn ~/projects/dotfiles/vscode/settings.json ~/Library/Application\ Support/Code/User/settings.json
[ ! -e ~/Library/Application\ Support/Code/User/keybindings.json ] && ln -sn ~/projects/dotfiles/vscode/keybindings.json ~/Library/Application\ Support/Code/User/keybindings.json
[ ! -e ~/Library/Application\ Support/Code/User/tasks.json ] && ln -sn ~/projects/dotfiles/vscode/tasks.json ~/Library/Application\ Support/Code/User/tasks.json
[ ! -e ~/Library/Application\ Support/Code/User/snippets ] && ln -sn ~/projects/dotfiles/vscode/snippets ~/Library/Application\ Support/Code/User/snippets

[ ! -e ~/.gitconfig ] && ln -sn ~/projects/dotfiles/home/.gitconfig ~/.gitconfig
[ ! -e ~/.gitconfig-signing ] && ln -sn ~/projects/dotfiles/home/.gitconfig-signing ~/.gitconfig-signing
[ ! -e ~/.zshrc ] && ln -sn ~/projects/dotfiles/home/.zshrc ~/.zshrc
[ ! -e ~/.profile ] && ln -sn ~/projects/dotfiles/home/.profile ~/.profile

[ ! -e ~/.config/mise ] && ln -sn ~/projects/dotfiles/mise ~/.config/mise
[ ! -e ~/.config/herdr/config.toml ] && ln -sn ~/projects/dotfiles/herdr/config.toml ~/.config/herdr/config.toml

[ ! -e ~/.config/nvim ] && ln -sn ~/projects/dotfiles/nvim ~/.config/nvim

[ ! -e ~/.claude/settings.json ] && ln -sn ~/projects/dotfiles/claude/settings.json ~/.claude/settings.json
[ ! -e ~/.claude/vetol.json ] && ln -sn ~/projects/dotfiles/claude/vetol.json ~/.claude/vetol.json
[ ! -e ~/.claude/.ripgreprc ] && ln -sn ~/projects/dotfiles/claude/.ripgreprc ~/.claude/.ripgreprc
[ ! -e ~/.claude/agents ] && ln -sn ~/projects/dotfiles/claude/agents ~/.claude/agents
[ ! -e ~/.claude/scripts ] && ln -sn ~/projects/dotfiles/claude/scripts ~/.claude/scripts
[ ! -e ~/.claude/skills ] && ln -sn ~/projects/dotfiles/claude/skills ~/.claude/skills
[ ! -e ~/.claude/hooks/pre-tool-bash-vetol.py ] && ln -sn ~/projects/dotfiles/claude/hooks/pre-tool-bash-vetol.py ~/.claude/hooks/pre-tool-bash-vetol.py
[ ! -e ~/.claude/hooks/pre-tool-read.py ] && ln -sn ~/projects/dotfiles/claude/hooks/pre-tool-read.py ~/.claude/hooks/pre-tool-read.py
