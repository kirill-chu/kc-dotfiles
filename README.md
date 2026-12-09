# KC-DOTFILES

This is my usual config files for my Debian environment.

This repo exists only for sharing config between my PCs. 

# Using

I use GNU Stow. 

Clone repository and go to the `kc-dotfiles` directory

- First command for creating a confing file for GNU Stow
```shell
stow -t $HOME stow
```
 This command creates `~/.stowrc` file and sets `--target=$HOME`

- After that you can use `stow` without  `-t`.
```shell
stow bash
stow nvim
# etc.
```

# Notes

## GNU Stow, configs, personalization and git

Perhaps for some config files you should not use `stow` because these file can be changed by some themes or specific apps like [kc-themeflow](https://github.com/kirill-chu/kc-themeflow) or pywal. For example dunst is handled by kc-themflow in my setup and I just copy config to `~/.config/dunst` instead of `stow dunst`.  

# Contain
## Config list

- Bash
- Neovim
- GNU Stow
- handlr-regex
- dunst
- xession

## Wrappers
- nnn-opener
- ewrap (editor wrapper for shell)

## Dependencies for some packages

1. Neovim. I use nnn file manager as file explorer in Neovim with this plugin https://github.com/luukvbaal/nnn.nvim
2. For some applications I use additional scripts (wrappers) and store them in ~/.local/bin.

