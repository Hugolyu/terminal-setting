# ~/.zshrc - Full Feature Minimal Prompt

source /etc/profile

# Environment variables
export MAMBA_ROOT_PREFIX="/Users/lyu/miniforge3"
export ZAI_CODING_PLAN_API_KEY=0ae7af040b4346e291c9beae82d4fc13.jfE9EfnMF8nrHvCm
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="/Library/Frameworks/R.framework/Resources/bin:$PATH"

# conda/mamba initialization
__conda_setup="$('/Users/lyu/miniforge3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Users/lyu/miniforge3/etc/profile.d/conda.sh" ]; then
        . "/Users/lyu/miniforge3/etc/profile.d/conda.sh"
    else
        export PATH="/Users/lyu/miniforge3/bin:$PATH"
    fi
fi
unset __conda_setup

if [ -f "/Users/lyu/miniforge3/etc/profile.d/mamba.sh" ]; then
    . "/Users/lyu/miniforge3/etc/profile.d/mamba.sh"
fi

# opencode
export PATH=/Users/lyu/.opencode/bin:$PATH

# zsh-autosuggestions
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#666"

# fzf setup
if [[ $- == *i* ]]; then
  source /opt/homebrew/opt/fzf/shell/key-bindings.zsh
  source /opt/homebrew/opt/fzf/shell/completion.zsh
fi

# bun completions
[ -s "/Users/lyu/.bun/_bun" ] && source "/Users/lyu/.bun/_bun"

# Basic zsh options
setopt no_nomatch
autoload -Uz bracketed-paste-magic
zle -N bracketed-paste bracketed-paste-magic
autoload -Uz url-quote-magic
zle -N self-insert url-quote-magic

eval "$(starship init zsh)"

# ================================
# mac geek ls style
# ================================
export CLICOLOR=1
export LSCOLORS="Exfxcxdxbxegedabagacad"

# ls aliases
alias ls='ls -GF'
alias ll='ls -lhGF'
alias la='ls -lahGF'

# ================================
# Research-friendly ls (lsr)
# ================================
function lsr() {
  ls -GFh "$@" | sed \
    -e 's/\(.*\.Rproj\)/\x1b[38;5;110m\1\x1b[0m/' \
    -e 's/\(DESCRIPTION\)/\x1b[38;5;110m\1\x1b[0m/' \
    -e 's/\(pyproject\.toml\)/\x1b[38;5;110m\1\x1b[0m/' \
    -e 's/\(\.git\)/\x1b[38;5;244m\1\x1b[0m/' \
    -e 's/\(\.R\|\.py\|\.sh\)/\x1b[38;5;180m\1\x1b[0m/' \
    -e 's/\(\.csv\|\.tsv\|\.xlsx\|\.rds\|\.gz\)/\x1b[38;5;151m\1\x1b[0m/'
}

# 科研目录自动检测（可选）
research_ls() {
  if [[ -f DESCRIPTION || -f pyproject.toml || -f requirements.txt || -d .git ]]; then
    ls -lhGF "$@"
  else
    ls -GF "$@"
  fi
}
