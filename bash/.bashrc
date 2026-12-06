# ~/.bashrc — главный конфиг Bash.
# Вся специфика вынесена в модули ~/.bash/*.sh.
# Не выполнять для неинтерактивных shell (scp, rsync и т.п.).
case $- in
    *i*) ;;
      *) return;;
esac

. $HOME/.bash/env
. $HOME/.bash/history
. $HOME/.bash/completion
. $HOME/.bash/keybindings
. $HOME/.bash/aliases
. $HOME/.bash/title
. $HOME/.bash/prompt
. $HOME/.bash/nnn

# Порядок важен: модули history/title/prompt дополняют PROMPT_COMMAND.
# for _module in env history completion keybindings aliases title prompt nnn; do
#     [ -f "$HOME/.bash/${_module}.sh" ] && . "$HOME/.bash/${_module}.sh"
# done
# unset _module
