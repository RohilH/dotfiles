# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Theme
ZSH_THEME="robbyrussell"

# Plugins
plugins=(
    git
    zsh-syntax-highlighting
    brew
    zsh-autosuggestions
    iterm2
    python
)

source $ZSH/oh-my-zsh.sh

# Aliases
alias k="kubectl"
alias gs="gt status"
alias gc="gt create"
alias codexx="codex -m gpt-5.2-codex -c reasoning_effort_level=xhigh --enable collaboration_modes --yolo"

# Smart branch checkout function - override oh-my-zsh git plugin alias
unalias gcm 2>/dev/null
function gcm() {
    local current_path="$PWD"
    local current_dir=$(basename "$PWD")
    local branch=""

    # Check if we're in clay-base or any subdirectory of clay-base
    if [[ "$current_path" == *"clay-base"* ]]; then
        branch="dev"
    # Check if we're in terraform directory (top-level, not nested)
    elif [[ "$current_path" == *"terraform"* ]]; then
        branch="main"
    # Check if we're in standalone public-actions (not within clay-base)
    elif [[ "$current_path" == *"public-actions"* ]] && [[ "$current_path" != *"clay-base"* ]]; then
        branch="master"
    else
        branch="dev"  # default fallback
    fi

    gt checkout "$branch" && gt sync
}

alias gcb="gt checkout"
alias gcq="git commit . -m 'savepoint' --no-verify"
alias sshqa="devtool dedicated-ssh-to-container --env qa --app core --component api --session-duration 10800"

export PATH="$PATH:$HOME/.local/bin"

# Function to get the current timestamp with milliseconds
function timestamp_milliseconds() {
    if command -v gdate &>/dev/null; then
        local nanoseconds=$(gdate "+%Y-%m-%d %H:%M:%S.%N")
        echo "${nanoseconds:0:23}"
    else
        date "+%Y-%m-%d %H:%M:%S"
    fi
}

# Customize the prompt
PROMPT='%{$fg_bold[green]%}$(timestamp_milliseconds)% ${ret_status}%{$fg_bold[green]%}%p %{$fg[cyan]%}%c %{$fg_bold[blue]%}$(git_prompt_info)%{$fg_bold[blue]%}%{$reset_color%}'

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Source local secrets/overrides if they exist (not tracked in git)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
