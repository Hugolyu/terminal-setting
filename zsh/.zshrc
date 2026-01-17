# ===== 🛡️ Neovim Protection =====
[[ -n "$NVIM" ]] && return

# ===== ⚡ Zinit Plugin Manager =====
if [[ ! -f "$HOME/.local/share/zinit/zinit.zsh" ]]; then
  print -P "%F{196}[ERROR]%f %B.zshrc%b: zinit not installed. Run: git clone https://github.com/zdharma-continuum/zinit ~/.local/share/zinit"
else
  export ZINIT_HOME="$HOME/.local/share/zinit"
  source "$ZINIT_HOME/zinit.zsh"

  # -------------------------------------------------
  # 🚀 Turbo Mode: Load plugins in background (faster startup)
  # -------------------------------------------------
  zi wait'1' for \
    zsh-users/zsh-syntax-highlighting \
    zsh-users/zsh-autosuggestions \
    zsh-users/zsh-completions \
    Aloxaf/fzf-tab

  # -------------------------------------------------
  # 🔧 Plugin Configuration
  # -------------------------------------------------

  # Autosuggestions: Gray highlight (avoid compete with cursor)
  export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#666"

  # FZF Tab: Use FZF for completions
  export FZF_TAB_PREVIEW="$fzf_base/share/fzf/shell/preview.bash 2>/dev/null || $fzf_base/share/fzf/shell/preview.zsh 2>/dev/null || echo 'preview not available'"

  # -------------------------------------------------
  # 🐍 Conda/Mamba (loaded after zinit)
  # -------------------------------------------------
  __conda_setup="$('$HOME/miniforge3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
  if [ $? -eq 0 ]; then
    eval "$__conda_setup"
  elif [ -f "$HOME/miniforge3/etc/profile.d/conda.sh" ]; then
    . "$HOME/miniforge3/etc/profile.d/conda.sh"
  else
    export PATH="$HOME/miniforge3/bin:$PATH"
  fi
  unset __conda_setup

  if [ -f "$HOME/miniforge3/etc/profile.d/mamba.sh" ]; then
    . "$HOME/miniforge3/etc/profile.d/mamba.sh"
  fi

  # -------------------------------------------------
  # ⭐ Starship Prompt (Homebrew version)
  # -------------------------------------------------
  eval "$(starship init zsh)"

  # -------------------------------------------------
  # 🍺 Homebrew Binaries (for completions/key-bindings)
  # -------------------------------------------------
  fzf_base=$(brew --prefix)/opt/fzf

  # FZF key-bindings (Ctrl+R, Ctrl+T, etc.)
  [[ -f "$fzf_base/shell/key-bindings.zsh" ]] && source "$fzf_base/shell/key-bindings.zsh"

  # -------------------------------------------------
  # 🥟 Bun Completions
  # -------------------------------------------------
  [[ -s "$HOME/.bun/_bun" ]] && source "$HOME/.bun/_bun"
fi

# ===== ⚙️ Zsh Options =====
setopt no_nomatch
autoload -Uz bracketed-paste-magic
zle -N bracketed-paste bracketed-paste-magic
autoload -Uz url-quote-magic
zle -N self-insert url-quote-magic

# ===== 🍎 Terminal Colors =====
export CLICOLOR=1
export LSCOLORS="Exfxcxdxbxegedabagacad"

# ===== 📋 Aliases =====
alias ls='ls -GF'
alias ll='ls -lhGF'
alias la='ls -lahGF'

# ===== 🔬 Research ls (lsr) =====
lsr() {
  ls -GFh "$@" | sed \
    -e 's/\(.*\.Rproj\)/\x1b[38;5;110m\1\x1b[0m/' \
    -e 's/\(DESCRIPTION\)/\x1b[38;5;110m\1\x1b[0m/' \
    -e 's/\(pyproject\.toml\)/\x1b[38;5;110m\1\x1b[0m/' \
    -e 's/\(\.git\)/\x1b[38;5;244m\1\x1b[0m/' \
    -e 's/\(\.R\|\.py\|\.sh\)/\x1b[38;5;180m\1\x1b[0m/' \
    -e 's/\(\.csv\|\.tsv\|\.xlsx\|\.rds\|\.gz\)/\x1b[38;5;151m\1\x1b[0m/'
}

# ===== 🔬 Research Directory Detection =====
research_ls() {
  if [[ -f DESCRIPTION || -f pyproject.toml || -f requirements.txt || -d .git ]]; then
    ls -lhGF "$@"
  else
    ls -GF "$@"
  fi
}
