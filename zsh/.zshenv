# ===== 🛡️ Neovim Protection =====
# Prevent Neovim embedded terminal from polluting shell
[[ -n "$NVIM" ]] && return

# ===== 📦 PATH Configuration (Homebrew first) =====
# Homebrew (MUST be first - overrides system tools)
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

# Java
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"

# Python
export PATH="/Library/Frameworks/Python.framework/Versions/3.10/bin:$PATH"

# Miniforge3 (conda/mamba)
export PATH="/Users/lyu/miniforge3/bin:$PATH"

# Mamba/Conda root prefix
export MAMBA_ROOT_PREFIX="$HOME/miniforge3"

# RVM
export PATH="/Users/lyu/.rvm/bin:$PATH"

# R
export PATH="/Library/Frameworks/R.framework/Resources/bin:$PATH"

# Bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Local tools
export PATH="$HOME/.local/bin:$PATH"

# OpenCode
export PATH="$HOME/.opencode/bin:$PATH"

# Project tools
export PATH="/Users/lyu/Projects/Containers/GWAS/Plink2:$PATH"

# System paths (last)
export PATH="$PATH:/usr/bin:/bin:/usr/sbin:/sbin"

# ===== 🔑 API Keys =====
export ZAI_CODING_PLAN_API_KEY="0ae7af040b4346e291c9beae82d4fc13.jfE9EfnMF8nrHvCm"
