# Zsh settings. Anything that also applies to bash belongs in .shellrc.

[[ -s "$HOME/.shellrc" ]] && source "$HOME/.shellrc"

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt append_history hist_ignore_dups hist_ignore_space

autoload -Uz compinit && compinit -i

# Same prompt as bash. %1v prints psvar[1] literally, whatever the branch name contains.
autoload -Uz add-zsh-hook
set_git_prompt() { psvar[1]=$(git_prompt) }
add-zsh-hook precmd set_git_prompt
PROMPT='%B%F{green}%n@%m%f%b:%B%F{blue}%~%F{red}%1v %(!.#.$) %f%b'

# Settings for this machine only, not tracked in the repository.
[[ -s "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
