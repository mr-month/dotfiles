# # TODO: don't use p10k at all, define it myself
# # should be high up top, anything requiring user input must be above this
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#   source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

# [[ -f "$HOME/.zsh/powerlevel10k/powerlevel10k.zsh-theme" ]] \
#   && source "$HOME/.zsh/powerlevel10k/powerlevel10k.zsh-theme"

# # To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


# prompt customization
export PROMPT=$'%B%S%F{black}%K{yellow}╭─ %~ %k%f%s%b\n%B%S%F{black}%K{yellow}╰─ %(!.#.$) %k%f%s%b'
export RPROMPT='%B%S%F{black}%K{yellow}%D %*%k%f%s%b'
# ╭─ ~/dotfiles 
# ╰─ $                                                                                                                                                                      26-11-16 0:44:50


# modifications to PATH
PATH="${HOME}/.local/bin:${PATH}"
export PATH

export PYENV_ROOT="${HOME}/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
(( $+commands[pyenv] )) && eval "$(pyenv init - zsh)"


# TODO: implement or mimic the behavior of these oh-my-zsh plugins/bundles:
#   - git-prompt
#   - z
#   - zsh-users/zsh-autosuggestions
#   - zsh-users/zsh-syntax-highlighting

# set default (text) editor, see https://unix.stackexchange.com/a/4861
command -v nvim > /dev/null 2>&1 \
  && export VISUAL='nvim' \
  || export VISUAL='vim'
export EDITOR="$VISUAL"

[[ -f "$HOME/.aliases" ]] && source "$HOME/.aliases"

# do not share history, thank you!
unsetopt share_history

# use user-specific ranger config only, don't load it twice
export RANGER_LOAD_DEFAULT_RC="FALSE"

# `help` command like in BASH (by default `run-help` is aliased to `man`)
autoload -Uz run-help
autoload -Uz run-help-git
autoload -Uz run-help-ip
autoload -Uz run-help-openssl
autoload -Uz run-help-p4
autoload -Uz run-help-sudo
autoload -Uz run-help-svk
autoload -Uz run-help-svn

(( ${+aliases[run-help]} )) && unalias run-help
alias help=run-help



# Emacs-style baseline
bindkey -e

# Home / End
bindkey "^[[H"  beginning-of-line
bindkey "^[[F"  end-of-line
bindkey "^[[1~" beginning-of-line
bindkey "^[[4~" end-of-line

# word movement
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word
bindkey "^[[1;3C" forward-word
bindkey "^[[1;3D" backward-word

