# Bash settings. Anything that also applies to zsh belongs in .shellrc.

[[ -s "$HOME/.shellrc" ]] && source "$HOME/.shellrc"

HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth
shopt -s histappend

PS1='\[\e[01;32m\]\u@\h\[\e[m\]:\[\e[01;34m\]\w\[\e[01;31m\]$(git_prompt) \$ \[\e[m\]'

# Settings for this machine only, not tracked in the repository.
[[ -s "$HOME/.bashrc.local" ]] && source "$HOME/.bashrc.local"
