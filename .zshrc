# vim: set filetype=zsh foldmethod=marker foldlevel=0:

#### header and definitions {{{

ZSHRC_FILE="${${(%):-%x}:A}"
DOTFILES_DIR="${ZSHRC_FILE:h}"

_debug_msg() {
    print -u2 "$*"
}

_source_if_exists() {
    [[ -f "$1" ]] \
        && source "$1" \
        || _debug_msg "failed to locate file '$1'"
}

#### }}}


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

_source_if_exists "$HOME/.aliases"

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


#### completions {{{

__LAZY_COMP_DEBUG=n

lazy_comp() {
    # Lazy evaluation of completion generators.
    # Supports: function name, string, or heredoc.
    # The provided code must define a function named _<cmd> (where <cmd> is passed as first argument).
    #
    # Examples:
    #   lazy_comp foo _foo_generator
    #   lazy_comp bar 'bar completion zsh'
    #   lazy_comp qwux <<'EOF'
    #       qwux completion zsh
    #   EOF

    local cmd="$1"
    local gen_func="_lazy_comp_gen_${cmd}"

    [[ $__LAZY_COMP_DEBUG == y ]] \
        && __lazy_comp_debug() { _debug_msg "lazy_comp ($1): $2"; } \
        || __lazy_comp_debug() { :; }

    __lazy_comp_debug "${cmd}" "setting up completion"

    if (( $# == 1 )); then
        __lazy_comp_debug "${cmd}" "generator recognized as heredoc"
        eval "${gen_func}() { $(cat) }"
    elif (( $# == 2 )); then
        if whence -w "$2" 2>/dev/null | grep -q 'function'; then
            __lazy_comp_debug "${cmd}" "generator recognized as function"
            gen_func="$2"
        else
            __lazy_comp_debug "${cmd}" "generator recognized as string"
            eval "${gen_func}() { $2 }"
        fi
    else
        _debug_msg "lazy_comp: bad usage"
        return 1
    fi

    eval "_${cmd}() {
        unfunction _${cmd} 2>/dev/null
        __lazy_comp_debug \"${cmd}\" \"running generator\"
        ${gen_func}
        _${cmd} \"\$@\"
    }"

    compdef "_${cmd}" "$cmd"
}


autoload -Uz compinit
compinit -D # do not produce .zcompdump
autoload -Uz _git
lazy_comp podman 'podman completion zsh'
lazy_comp make '_source_if_exists "${DOTFILES_DIR}/completions/zsh/make.comp"'

#### }}}
