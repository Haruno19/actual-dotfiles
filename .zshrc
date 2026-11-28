#*** EXPORT ***#

export PATH="/usr/local/bin:/Users/haru/dotfiles/scripts:$PATH"
export DOTNET_CLI_TELEMETRY_OPTOUT=1
export DOTNET_ROOT=/usr/local/share/dotnet
export PATH="$DOTNET_ROOT:$PATH"
export HOMEBREW_NO_ENV_HINTS=1
# export DEVKITPRO=/opt/devkitpro
# export DEVKITARM="${DEVKITPRO}/devkitARM"
# export DEVKITPPC="${DEVKITPRO}/devkitPPC"
# export PATH="${DEVKITPRO}/tools/bin:${PATH}"
eval "$(gdircolors -b)"
LS_COLORS="${LS_COLORS/di=01;34:/di=01;33:}"  # remap dirs to ochre (palette 3 = #DBBC7F)
alias ls='gls --color=auto'

#*** ZSH ***#

# Colors (needed by prompt)
autoload -Uz colors && colors

# Prompt + git branch
git_prompt_info() {
  local branch
  branch=$(git symbolic-ref --short HEAD 2>/dev/null) || return
  local dirty
  [[ -n $(git status --porcelain 2>/dev/null) ]] \
    && dirty="${ZSH_THEME_GIT_PROMPT_DIRTY}" \
    || dirty="${ZSH_THEME_GIT_PROMPT_CLEAN}"
  echo "${ZSH_THEME_GIT_PROMPT_PREFIX}${branch}${dirty}${ZSH_THEME_GIT_PROMPT_SUFFIX}"
}

setopt PROMPT_SUBST

source ~/.zsh/themes/cdimascio-lambda.zsh
# source ~/.zsh/themes/aditya.zsh
# source ~/.zsh/themes/haru_min.zsh

# History
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=10000
setopt EXTENDED_HISTORY SHARE_HISTORY HIST_EXPIRE_DUPS_FIRST HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_VERIFY

# Completion
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'  # case-insensitive

# Keybindings
bindkey -e  # emacs mode (what OMZ defaults to)
bindkey '^[[A' history-beginning-search-backward
bindkey '^[[B' history-beginning-search-forward

# Plugins (Homebrew-installed)
source ~/.zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source ~/.zsh/plugins/zsh-shift-select/zsh-shift-select.plugin.zsh

#*** MACOS SETTINGS ***#
# defaults write -g NSConvolutionOverride1 -float 10
# defaults write -g NSSplitViewItemSidebarDefaultsToFloatingAppearance -bool false
# Toolbar scroll edge effect ("scroll pocket"), tested on macOS 27.2 (2026-11-09).
# The hard blur band is already the default for AppKit toolbars. No key forces it
# over an app that asks for .soft (SwiftUI's automatic style resolves to soft).
# Undocumented: try per app first (com.apple.<app> instead of -g), relaunch the app, undo with `defaults delete`.
# defaults write -g NSScrollPocketUseOpaqueHardPockets -bool true     # solid opaque bar, no blur; also overrides .soft
# defaults write -g NSScrollPocketThinFilmUsesBlurFill -bool false    # darker tinted band, less blur
# defaults write -g NSScrollPocketEnabled -bool false                 # no edge effect: content shows sharp under the toolbar
# defaults write -g MPV8 -bool false                                  # older pre-27 material pipeline; changes more than toolbars
# No visible effect: NSScrollPocketStyle, HardPocketEnabled, MPV8FlagExplicitSoftPockets

#*** FUNCTIONS ***#

code () { VSCODE_CWD="$PWD" open -n -a "/Applications/Visual Studio Code.app" --args $* ;}

#*** ALIAS ***#

alias gncc="/opt/homebrew/bin/gcc-13"
alias gn++="/opt/homebrew/bin/g++-13"
alias cd=z
alias cat=bat
alias venv="source .venv/bin/activate"
alias sshon="sudo /usr/sbin/sshd -p 2219"
alias sshoff="sudo pkill -9 sshd"

#*** EVALS ***#

eval "$(zoxide init zsh)"
eval "$(fzf --zsh)"

#*** PYENV ***#

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init --path)"
eval "$(pyenv init -)"

# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/haru/.docker/completions $fpath)
autoload -Uz compinit
(( ${+_comps[docker]} )) || compinit
# End of Docker CLI completions
