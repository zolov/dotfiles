source_if_exists () {
    if test -r "$1"; then
        source "$1"
    fi
}

source_if_exists $HOME/.env.sh
source_if_exists ~/.config/zsh/extensions/aliases.zsh
source_if_exists ~/.config/zsh/extensions/history.sh
source_if_exists ~/.config/zsh/extensions/git.sh
source_if_exists ~/.secenv
source_if_exists ~/.config/zsh/extensions/nvimswitcher.zsh
source_if_exists ~/.config/zsh/extensions/docker-aliases.sh
source_if_exists ~/.config/zsh/extensions/sdkman.sh

export ZSH="$HOME/.oh-my-zsh"

export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'

precmd() {
    source ~/.config/zsh/extensions/aliases.zsh
}

plugins=(
	asdf
	fzf
	fzf-zsh-plugin
	zsh-vi-mode
	thefuck
	git
	git-flow
	gitignore
	colored-man-pages
	fasd
	brew
	macos
	tumult
	common-aliases
	vscode
	magic-enter
	copypath
	kubectl
	kubectl-autocomplete
	opentofu
	zsh-autosuggestions
	zsh-syntax-highlighting
)

ZSH_DISABLE_COMPFIX="true"

export EZA_COLORS="$(vivid generate catppuccin-mocha)"
fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src
source "$ZSH/oh-my-zsh.sh"

compdef kubecolor=kubectl
source <(carapace _carapace)

# FZF-TAB CONFIGURATION
zstyle ':fzf-tab:*' use-fzf-default-opts yes

# Key bindings
function zvm_after_init() {
  zvm_bindkey viins '^@' autosuggest-accept
  zvm_bindkey viins '^y' autosuggest-accept
  zvm_bindkey viins '^e' autosuggest-clear
  zvm_bindkey viins 'jj' vi-cmd-mode
}

eval "$(fzf --zsh)"

fpath+=${ZDOTDIR:-~}/.zsh_functions

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

export HOMEBREW_PREFIX="/opt/homebrew";
export HOMEBREW_CELLAR="/opt/homebrew/Cellar";
export HOMEBREW_REPOSITORY="/opt/homebrew";
fpath[1,0]="/opt/homebrew/share/zsh/site-functions";
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin${PATH+:$PATH}";
[ -z "${MANPATH-}" ] || export MANPATH=":${MANPATH#:}";
export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}";

export XDG_CONFIG_HOME="$HOME/.config"
export PATH="$PATH:$HOME/.local/bin"
export PATH="/usr/local/texlive/2025basic/bin/universal-darwin:$PATH"

export GOPATH="$(asdf where golang)/packages"
export GOROOT="$(asdf where golang)/go"
export PATH="$PATH:$GOROOT/bin"

autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /opt/homebrew/bin/tofu tofu

. "$HOME/.atuin/bin/env"


if [[ -n "$REX_BIN_DIR" ]]; then
    export PATH="$REX_BIN_DIR:$PATH"
fi

eval "$(atuin init zsh)"
