#!/bin/bash

BASEDIR=$( cd "$( dirname "$0" )" && pwd )

echo $BASEDIR

ln -sfn $BASEDIR/zsh/zshrc ~/.zshrc
ln -sfn $BASEDIR/zsh/zsh_alias ~/.zsh_alias
ln -sfn $BASEDIR/zsh/zsh_functions ~/.zsh_functions
mkdir -p ~/.hammerspoon
ln -sfn $BASEDIR/.hammerspoon/init.lua ~/.hammerspoon/init.lua
ln -sfn $BASEDIR/.hammerspoon/window_management.lua ~/.hammerspoon/window_management.lua
ln -sfn $BASEDIR/vim/vimrc ~/.vimrc
ln -sfn $BASEDIR/vim/vimrc.plugins ~/.vimrc.plugins
ln -sfn $BASEDIR/vim/xvimrc ~/.xvimrc
# vimrc points swap/backup/undo here; vim does not create them itself
mkdir -p ~/.vim/swap ~/.vim/backup ~/.vim/undo
ln -sfn $BASEDIR/git/gitconfig ~/.gitconfig
# ln -s $BASEDIR/tmux/tmux.config ~/.tmux.config

# Rex: init.lua for bindings/actions; app settings via defaults
mkdir -p ~/.config/rex ~/.local/bin
ln -sfn $BASEDIR/rex/init.lua ~/.config/rex/init.lua
defaults write com.superlogical.rex Workspace.terminalCopyOnSelect -bool true
# keep Rex's built-in Tailscale off (it uploads logs to log.tailscale.io when on)
defaults write com.superlogical.rex rex.server.tailnet-enabled -bool false
# InfoSec guardrail: no update checkers (update Rex by hand)
defaults write com.superlogical.rex SUEnableAutomaticChecks -bool false
defaults write com.superlogical.rex SUAutomaticallyUpdate -bool false

# Ghostty: config + Rex-derived themes (Abyssal Trench / Merino Light)
mkdir -p ~/.config/ghostty
ln -sfn $BASEDIR/ghostty/config ~/.config/ghostty/config
ln -sfn $BASEDIR/ghostty/themes ~/.config/ghostty/themes

# personal commands on PATH (zshrc puts ~/.local/bin first)
ln -sfn $BASEDIR/bin/wt ~/.local/bin/wt

# oh-my-zsh custom theme (must go under custom/ so omz updates don't clobber it)
mkdir -p ~/.oh-my-zsh/custom/themes
ln -sf $BASEDIR/zsh/intheloop.zsh-theme ~/.oh-my-zsh/custom/themes/intheloop.zsh-theme

# keyboard repeat rate.
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
defaults write com.apple.Accessibility KeyRepeatDelay 0.166666666
defaults write com.apple.Accessibility KeyRepeatEnabled 1
defaults write com.apple.Accessibility KeyRepeatInterval 0.016666666
defaults write -g KeyRepeat -int 1
defaults write -g InitialKeyRepeat -int 10
