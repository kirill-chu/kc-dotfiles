# ~/.bashrc — main Bash config.
# All specific settins set in the modules ~/.config/bash

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# Loading modules
. $HOME/.config/bash/env
. $HOME/.config/bash/history
. $HOME/.config/bash/completion
. $HOME/.config/bash/keybindings
. $HOME/.config/bash/aliases
. $HOME/.config/bash/title
. $HOME/.config/bash/prompt
. $HOME/.config/bash/nnn
. $HOME/.cargo/env
