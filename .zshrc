# vim: set filetype=zsh foldmethod=marker foldlevel=0:

#### todos {{{

# TODO: implement or mimic the behavior of these oh-my-zsh plugins/bundles:
#   - git-prompt
#   - z
#   - zsh-users/zsh-autosuggestions
#   - zsh-users/zsh-syntax-highlighting

#### }}}


#### prompt customization {{{

export PROMPT=$'%B%S%F{black}%K{yellow}╭─ %~ %k%f%s%b\n%B%S%F{black}%K{yellow}╰─ %(!.#.$) %k%f%s%b'
export RPROMPT='%B%S%F{black}%K{yellow}%D %*%k%f%s%b'
# ╭─ ~/dotfiles 
# ╰─ $                                                                                                                                                                      26-11-16 0:44:50

#### }}}


#### modifications to PATH {{{

PATH="${HOME}/.local/bin:${PATH}"
export PATH

export PYENV_ROOT="${HOME}/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
(( $+commands[pyenv] )) && eval "$(pyenv init - zsh)"

#### }}}


#### command aliases {{{

# set default (text) editor, see https://unix.stackexchange.com/a/4861
command -v nvim > /dev/null 2>&1 \
  && export VISUAL='nvim' \
  || export VISUAL='vim'
export EDITOR="$VISUAL"

[[ -f "$HOME/.aliases" ]] && source "$HOME/.aliases"

#### }}}


#### history {{{

[ -z "$HISTFILE" ] && HISTFILE="$HOME/.zsh_history"
[ "$HISTSIZE" -lt 50000 ] && HISTSIZE=50000 # in memory
[ "$SAVEHIST" -lt 10000 ] && SAVEHIST=10000 # in save file

unsetopt share_history           # DO NOT share history across sessions

setopt append_history            # append instead of overwrite (default but I like being explicit)
unsetopt inc_append_history      # don't save after each command
unsetopt inc_append_history_time # dtto but after command finishes

setopt extended_history          # record timestamp + duration
setopt hist_expire_dups_first    # expire duplicates first when trimming
setopt hist_ignore_dups          # don't record consecutive duplicates
setopt hist_ignore_space         # ignore commands starting with space
setopt hist_verify               # show expanded history before executing

#### }}}


#### program-specific configurations {{{

# use user-specific ranger config only, don't load it twice
export RANGER_LOAD_DEFAULT_RC="FALSE"

#### }}}


#### help {{{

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

#### }}}


#### keybinds {{{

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

#### }}}

