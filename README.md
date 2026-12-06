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

## Config list

- Bash
- Neovim
- GNU Stow

## Dependies for some packages

1. Neovim. I use nnn file manager as file explorer in Neovim with this plugin https://github.com/luukvbaal/nnn.nvim
2. nnn. I use my on wrappers for edior and opener you should check some options in the bash config and replace them with yours.

