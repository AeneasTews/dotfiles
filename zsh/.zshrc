export PATH="$HOME/.local/bin:$PATH"

# Git prompt ---
# git-prompt.sh ships with Apple's Command Line Tools. Inside a repo the
# prompt shows the branch plus: * unstaged, + staged, % untracked,
# $ stashed, and =/</>/<> for even/behind/ahead/diverged from upstream.
GIT_PS1_DESCRIBE_STYLE='contains'
GIT_PS1_SHOWCOLORHINTS='y'
GIT_PS1_SHOWDIRTYSTATE='y'
GIT_PS1_SHOWSTASHSTATE='y'
GIT_PS1_SHOWUNTRACKEDFILES='y'
GIT_PS1_SHOWUPSTREAM='auto'

source /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh

setopt prompt_subst
precmd_functions+=(__zsh_git_prompt)
# __git_ps1 rebuilds PS1 every prompt, wiping the "(venv)" prefix that
# activate adds, so add the venv name here and stop activate from doing it.
export VIRTUAL_ENV_DISABLE_PROMPT=1
__zsh_git_prompt() {
  local venv=''
  [[ -n $VIRTUAL_ENV ]] && venv="(${VIRTUAL_ENV_PROMPT:-${VIRTUAL_ENV:t}}) "
  venv=${venv//\(\(/\(}; venv=${venv//\)\)/\)}  # some activate scripts already wrap the name in ()
  __git_ps1 "${venv}%n@%m %1~" ' %# ' ' (%s)'
}


# general editor
export EDITOR=nvim

# odin
export PATH="$HOME/opt/Odin:$PATH"
export PATH="$HOME/opt/ols:$PATH"

# history ---
# macOS's /etc/zshrc keeps only the last 1,000 commands. Keep everything,
# and record when each command ran (for shell-wrapped's yearly review).
HISTSIZE=1000000
SAVEHIST=1000000
setopt EXTENDED_HISTORY

# cargo
export PATH="/Users/aeneastews/.cargo/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/Users/aeneastews/.local/bin:$PATH"
